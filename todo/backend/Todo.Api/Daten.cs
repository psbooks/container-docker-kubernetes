using System.ComponentModel.DataAnnotations;
using Microsoft.EntityFrameworkCore;

namespace Todo.Api;

/// <summary>Eine Aufgabe der To-do-Liste.</summary>
public class Aufgabe
{
    public int Id { get; set; }

    [MaxLength(200)]
    public required string Titel { get; set; }

    public bool Erledigt { get; set; }

    public DateTimeOffset ErstelltAm { get; set; } = DateTimeOffset.UtcNow;

    /// <summary>Optionales Fälligkeitsdatum (seit Version 1.1.0, Kapitel 11.5).</summary>
    public DateOnly? FaelligAm { get; set; }

    /// <summary>1 = hoch, 2 = normal, 3 = niedrig (seit Version 1.2.0, Kapitel 26.8).</summary>
    public int Prioritaet { get; set; } = Prioritaeten.Normal;
}

/// <summary>Erlaubte Werte für die Priorität.</summary>
public static class Prioritaeten
{
    public const int Hoch = 1, Normal = 2, Niedrig = 3;
    public static bool Gueltig(int wert) => wert is >= Hoch and <= Niedrig;
}

/// <summary>Datenbankzugriff über Entity Framework Core.</summary>
public class TodoDb(DbContextOptions<TodoDb> options) : DbContext(options)
{
    public DbSet<Aufgabe> Aufgaben => Set<Aufgabe>();

    protected override void OnModelCreating(ModelBuilder modelBuilder)
    {
        // Standardwert in der Datenbank: Ältere API-Versionen kennen die Spalte nicht und lassen sie
        // beim Einfügen weg – das Schema bleibt abwärtskompatibel (erst erweitern, später aufräumen, Kapitel 25.5).
        modelBuilder.Entity<Aufgabe>().Property(a => a.Prioritaet)
            .HasDefaultValue(Prioritaeten.Normal)
            .HasSentinel(0);
    }
}

/// <summary>
/// Pflichtkonfiguration, beim Start geprüft (Kapitel 17.4).
/// Gelesen aus dem Abschnitt "ConnectionStrings", per Umgebungsvariable: ConnectionStrings__Todo
/// </summary>
public class Verbindungen
{
    [Required(ErrorMessage = "ConnectionStrings:Todo fehlt (Umgebungsvariable ConnectionStrings__Todo).")]
    public string? Todo { get; set; }
}

/// <summary>Fehlersimulation für Kapitel 20–22 und 26. Nur aktiv, wenn Fehlersimulation__Aktiv=true.</summary>
public class Fehlersimulation
{
    public bool Aktiv { get; set; }
    public int StartVerzoegerungSekunden { get; set; }

    // Zur Laufzeit über /api/simulation/haengen umgeschaltet
    public volatile bool Haengt;
}
