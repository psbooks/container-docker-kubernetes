using System.Net;
using System.Net.Http.Json;
using Microsoft.EntityFrameworkCore;
using Microsoft.Extensions.DependencyInjection;

namespace Todo.Api.Tests;

/// <summary>
/// Stellt die Testdatenbank bereit: Verbindungszeichenfolge aus TODO_TEST_DB, Schema per Migration.
/// Ohne TODO_TEST_DB werden die Integrationstests übersprungen (nicht als Fehler gewertet).
/// </summary>
public class Testdatenbank : IAsyncLifetime
{
    public static readonly string? Verbindung = Environment.GetEnvironmentVariable("TODO_TEST_DB");
    public ApiFabrik? Fabrik { get; private set; }

    public async ValueTask InitializeAsync()
    {
        if (Verbindung is null) return;
        Fabrik = new ApiFabrik(Verbindung);
        using var bereich = Fabrik.Services.CreateScope();
        var db = bereich.ServiceProvider.GetRequiredService<TodoDb>();
        await db.Database.EnsureDeletedAsync();   // frische Datenbank für jeden Testlauf
        await db.Database.MigrateAsync();         // dieselben Migrationen wie das Bundle (Kapitel 10.5)
    }

    public async ValueTask DisposeAsync()
    {
        if (Fabrik is not null) await Fabrik.DisposeAsync();
    }
}

/// <summary>Integrationstests gegen eine echte PostgreSQL-Datenbank (lokal im Container, in der Pipeline als Dienst-Container).</summary>
[Trait("Kategorie", "Integration")]
public class MitDatenbankTests(Testdatenbank testdb) : IClassFixture<Testdatenbank>
{
    private HttpClient Client()
    {
        Assert.SkipWhen(Testdatenbank.Verbindung is null, "TODO_TEST_DB ist nicht gesetzt – Integrationstests übersprungen.");
        return testdb.Fabrik!.CreateClient();
    }

    [Fact]
    public async Task Readiness_meldet_bereit()
    {
        var antwort = await Client().GetAsync("/health/ready", TestContext.Current.CancellationToken);
        Assert.Equal(HttpStatusCode.OK, antwort.StatusCode);
    }

    [Fact]
    public async Task Aufgabe_anlegen_abhaken_loeschen()
    {
        var client = Client();
        var ct = TestContext.Current.CancellationToken;

        var angelegt = await client.PostAsJsonAsync("/api/aufgaben", new { titel = "  Milch kaufen  " }, ct);
        Assert.Equal(HttpStatusCode.Created, angelegt.StatusCode);
        var aufgabe = await angelegt.Content.ReadFromJsonAsync<Aufgabe>(ct);
        Assert.NotNull(aufgabe);
        Assert.Equal("Milch kaufen", aufgabe.Titel);   // Leerzeichen werden entfernt
        Assert.False(aufgabe.Erledigt);

        var liste = await client.GetFromJsonAsync<List<Aufgabe>>("/api/aufgaben", ct);
        Assert.Contains(liste!, a => a.Id == aufgabe.Id);

        var abgehakt = await client.PutAsJsonAsync($"/api/aufgaben/{aufgabe.Id}/erledigt", new { erledigt = true }, ct);
        Assert.True((await abgehakt.Content.ReadFromJsonAsync<Aufgabe>(ct))!.Erledigt);

        Assert.Equal(HttpStatusCode.NoContent, (await client.DeleteAsync($"/api/aufgaben/{aufgabe.Id}", ct)).StatusCode);
        Assert.Equal(HttpStatusCode.NotFound, (await client.DeleteAsync($"/api/aufgaben/{aufgabe.Id}", ct)).StatusCode);
    }

    [Fact]
    public async Task Faelligkeitsdatum_wird_gespeichert()   // seit 1.1.0
    {
        var client = Client();
        var ct = TestContext.Current.CancellationToken;
        var mit = await (await client.PostAsJsonAsync("/api/aufgaben", new { titel = "mit Datum", faelligAm = "2026-12-24" }, ct)).Content.ReadFromJsonAsync<Aufgabe>(ct);
        Assert.Equal(new DateOnly(2026, 12, 24), mit!.FaelligAm);
        var ohne = await (await client.PostAsJsonAsync("/api/aufgaben", new { titel = "ohne Datum" }, ct)).Content.ReadFromJsonAsync<Aufgabe>(ct);
        Assert.Null(ohne!.FaelligAm);
    }

    [Fact]
    public async Task Prioritaet_Standardwert_und_wichtige_Aufgaben()   // seit 1.2.0
    {
        var client = Client();
        var ct = TestContext.Current.CancellationToken;
        var normal = await (await client.PostAsJsonAsync("/api/aufgaben", new { titel = "ohne Angabe" }, ct)).Content.ReadFromJsonAsync<Aufgabe>(ct);
        Assert.Equal(Prioritaeten.Normal, normal!.Prioritaet);

        var wichtig = await (await client.PostAsJsonAsync("/api/aufgaben", new { titel = "dringend", prioritaet = 1 }, ct)).Content.ReadFromJsonAsync<Aufgabe>(ct);
        var liste = await client.GetFromJsonAsync<List<Aufgabe>>("/api/aufgaben/wichtig", ct);
        Assert.Contains(liste!, a => a.Id == wichtig!.Id);
        Assert.DoesNotContain(liste!, a => a.Id == normal.Id);

        var geaendert = await client.PutAsJsonAsync($"/api/aufgaben/{normal.Id}/prioritaet", new { prioritaet = 1 }, ct);
        Assert.Equal(Prioritaeten.Hoch, (await geaendert.Content.ReadFromJsonAsync<Aufgabe>(ct))!.Prioritaet);
    }

    [Fact]
    public async Task Unbekannte_Aufgabe_abhaken_liefert_404()
    {
        var antwort = await Client().PutAsJsonAsync("/api/aufgaben/999999/erledigt", new { erledigt = true }, TestContext.Current.CancellationToken);
        Assert.Equal(HttpStatusCode.NotFound, antwort.StatusCode);
    }

    [Fact]
    public async Task Erledigte_Aufgaben_stehen_am_Ende()
    {
        var client = Client();
        var ct = TestContext.Current.CancellationToken;
        var erste = await (await client.PostAsJsonAsync("/api/aufgaben", new { titel = "zuerst angelegt" }, ct)).Content.ReadFromJsonAsync<Aufgabe>(ct);
        var zweite = await (await client.PostAsJsonAsync("/api/aufgaben", new { titel = "danach angelegt" }, ct)).Content.ReadFromJsonAsync<Aufgabe>(ct);
        await client.PutAsJsonAsync($"/api/aufgaben/{erste!.Id}/erledigt", new { erledigt = true }, ct);

        var liste = await client.GetFromJsonAsync<List<Aufgabe>>("/api/aufgaben", ct);
        Assert.True(liste!.FindIndex(a => a.Id == zweite!.Id) < liste.FindIndex(a => a.Id == erste.Id));
    }
}
