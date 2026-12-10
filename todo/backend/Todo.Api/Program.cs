// To-do-API – Begleitprojekt zum Buch „Container, Docker und Kubernetes“
using System.Diagnostics;
using System.Reflection;
using Microsoft.AspNetCore.Diagnostics.HealthChecks;
using Microsoft.EntityFrameworkCore;
using Microsoft.Extensions.Diagnostics.HealthChecks;
using Microsoft.Extensions.Options;
using Todo.Api;

var builder = WebApplication.CreateBuilder(args);

// --- Konfiguration prüfen: fehlt die Verbindungszeichenfolge, bricht der Start ab (Kapitel 17.4) ---
builder.Services.AddOptions<Verbindungen>()
    .Bind(builder.Configuration.GetSection("ConnectionStrings"))
    .ValidateDataAnnotations()
    .ValidateOnStart();

// --- Datenbank mit Wiederholungslogik bei kurzen Ausfällen (Kapitel 11.3) ---
builder.Services.AddDbContext<TodoDb>((sp, options) =>
    options.UseNpgsql(
        builder.Configuration.GetConnectionString("Todo"),
        npgsql => npgsql.EnableRetryOnFailure()));

// --- Fehlersimulation (nur mit Fehlersimulation__Aktiv=true) ---
var simulation = builder.Configuration.GetSection("Fehlersimulation").Get<Fehlersimulation>() ?? new Fehlersimulation();
builder.Services.AddSingleton(simulation);

// --- Gesundheitsprüfungen: live = Prozess antwortet, ready = zusätzlich Datenbank erreichbar (Kapitel 20) ---
builder.Services.AddHealthChecks()
    .AddCheck("prozess", () => simulation.Haengt
        ? HealthCheckResult.Unhealthy("Fehlersimulation: Anwendung hängt")
        : HealthCheckResult.Healthy(), tags: ["live"])
    // Echte Abfrage statt reinem Verbindungstest: Der erste Aufruf übersetzt EF-Abfragen und öffnet
    // Verbindungen (getestet: 2–5 s). So meldet ein neuer Pod erst „bereit“, wenn er aufgewärmt ist (Kapitel 20.7).
    .AddDbContextCheck<TodoDb>("datenbank", tags: ["ready"], customTestQuery: async (db, ct) =>
    {
        await db.Aufgaben.OrderBy(a => a.Erledigt).ThenBy(a => a.Id).Take(1).ToListAsync(ct);
        return true;
    });

// Prüfungen begrenzen: Ohne Zeitlimit wartet die Datenbankprüfung bei einem Ausfall die gesamte
// Wiederholungslogik ab (> 30 s) – zu lang für eine Readiness-Probe (Kapitel 20.5, getestet).
builder.Services.Configure<HealthCheckServiceOptions>(o =>
{
    foreach (var pruefung in o.Registrations) pruefung.Timeout = TimeSpan.FromSeconds(3);
});

var app = builder.Build();

if (simulation.Aktiv && simulation.StartVerzoegerungSekunden > 0)
{
    app.Logger.LogWarning("Fehlersimulation: Start wird um {Sekunden} s verzögert", simulation.StartVerzoegerungSekunden);
    await Task.Delay(TimeSpan.FromSeconds(simulation.StartVerzoegerungSekunden));
}

var version = Assembly.GetExecutingAssembly()
    .GetCustomAttribute<AssemblyInformationalVersionAttribute>()?.InformationalVersion ?? "unbekannt";

app.MapHealthChecks("/health/live", new HealthCheckOptions { Predicate = c => c.Tags.Contains("live") });
app.MapHealthChecks("/health/ready", new HealthCheckOptions { Predicate = _ => true });

var api = app.MapGroup("/api");

api.MapGet("/info", () => new { version, rechner = Environment.MachineName, umgebung = app.Environment.EnvironmentName });

api.MapGet("/aufgaben", async (TodoDb db) =>
    await db.Aufgaben.OrderBy(a => a.Erledigt).ThenBy(a => a.Id).ToListAsync());

api.MapPost("/aufgaben", async (NeueAufgabe neu, TodoDb db) =>
{
    if (string.IsNullOrWhiteSpace(neu.Titel) || neu.Titel.Length > 200)
        return Results.ValidationProblem(new Dictionary<string, string[]> { ["titel"] = ["Titel fehlt oder ist länger als 200 Zeichen."] });
    var prioritaet = neu.Prioritaet ?? Prioritaeten.Normal;
    if (!Prioritaeten.Gueltig(prioritaet))
        return Results.ValidationProblem(new Dictionary<string, string[]> { ["prioritaet"] = ["Priorität muss 1 (hoch), 2 (normal) oder 3 (niedrig) sein."] });
    var aufgabe = new Aufgabe { Titel = neu.Titel.Trim(), FaelligAm = neu.FaelligAm, Prioritaet = prioritaet };
    db.Aufgaben.Add(aufgabe);
    await db.SaveChangesAsync();
    return Results.Created($"/api/aufgaben/{aufgabe.Id}", aufgabe);
});

api.MapPut("/aufgaben/{id:int}/erledigt", async (int id, ErledigtStatus status, TodoDb db) =>
{
    var aufgabe = await db.Aufgaben.FindAsync(id);
    if (aufgabe is null) return Results.NotFound();
    aufgabe.Erledigt = status.Erledigt;
    await db.SaveChangesAsync();
    return Results.Ok(aufgabe);
});

// Seit Version 1.2.0 (Kapitel 26.8): Priorität ändern und offene wichtige Aufgaben abfragen
api.MapPut("/aufgaben/{id:int}/prioritaet", async (int id, PrioritaetStatus status, TodoDb db) =>
{
    if (!Prioritaeten.Gueltig(status.Prioritaet))
        return Results.ValidationProblem(new Dictionary<string, string[]> { ["prioritaet"] = ["Priorität muss 1 (hoch), 2 (normal) oder 3 (niedrig) sein."] });
    var aufgabe = await db.Aufgaben.FindAsync(id);
    if (aufgabe is null) return Results.NotFound();
    aufgabe.Prioritaet = status.Prioritaet;
    await db.SaveChangesAsync();
    return Results.Ok(aufgabe);
});

api.MapGet("/aufgaben/wichtig", async (TodoDb db) =>
    await db.Aufgaben.Where(a => !a.Erledigt && a.Prioritaet == Prioritaeten.Hoch)
        .OrderBy(a => a.Id).ToListAsync());

api.MapDelete("/aufgaben/{id:int}", async (int id, TodoDb db) =>
{
    var geloescht = await db.Aufgaben.Where(a => a.Id == id).ExecuteDeleteAsync();
    return geloescht == 0 ? Results.NotFound() : Results.NoContent();
});

if (simulation.Aktiv)
{
    app.Logger.LogWarning("Fehlersimulation ist AKTIV – nicht für den Betrieb gedacht");
    var sim = api.MapGroup("/simulation");
    // Liveness scheitern lassen (Kapitel 20.2)
    sim.MapPost("/haengen", (Fehlersimulation s) => { s.Haengt = true; return Results.Ok("Liveness meldet ab jetzt Fehler"); });
    // CPU-Last für den Autoscaler (Kapitel 21.5)
    sim.MapGet("/cpu", (int? ms) =>
    {
        var dauer = TimeSpan.FromMilliseconds(Math.Clamp(ms ?? 200, 1, 5000));
        var uhr = Stopwatch.StartNew();
        double x = 0;
        while (uhr.Elapsed < dauer) x += Math.Sqrt(uhr.ElapsedTicks);
        return Results.Ok(new { rechner = Environment.MachineName, millisekunden = (int)uhr.ElapsedMilliseconds });
    });
}

app.Run();

record NeueAufgabe(string Titel, DateOnly? FaelligAm, int? Prioritaet);
record ErledigtStatus(bool Erledigt);
record PrioritaetStatus(int Prioritaet);
