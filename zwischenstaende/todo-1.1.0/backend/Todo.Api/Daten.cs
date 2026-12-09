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
}

/// <summary>Datenbankzugriff über Entity Framework Core.</summary>
public class TodoDb(DbContextOptions<TodoDb> options) : DbContext(options)
{
    public DbSet<Aufgabe> Aufgaben => Set<Aufgabe>();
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
