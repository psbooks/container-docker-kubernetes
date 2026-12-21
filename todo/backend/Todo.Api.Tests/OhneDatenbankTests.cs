using System.ComponentModel.DataAnnotations;
using System.Net;
using System.Net.Http.Json;

namespace Todo.Api.Tests;

/// <summary>
/// Unit-Tests: brauchen keine Datenbank. Die Verbindungszeichenfolge zeigt absichtlich ins Leere –
/// geprüft wird nur, was ohne Datenbankzugriff beantwortet wird.
/// </summary>
public class OhneDatenbankTests : IDisposable
{
    private readonly ApiFabrik _fabrik = new("Host=nicht-vorhanden.invalid;Database=todo;Username=x;Password=x");

    public void Dispose() => _fabrik.Dispose();

    [Fact]
    public async Task Liveness_antwortet_ohne_Datenbank()
    {
        var antwort = await _fabrik.CreateClient().GetAsync("/health/live", TestContext.Current.CancellationToken);
        Assert.Equal(HttpStatusCode.OK, antwort.StatusCode);
    }

    [Fact]
    public async Task Info_liefert_Version_und_Umgebung()
    {
        var info = await _fabrik.CreateClient().GetFromJsonAsync<Info>("/api/info", TestContext.Current.CancellationToken);
        Assert.NotNull(info);
        Assert.False(string.IsNullOrWhiteSpace(info.Version));
        Assert.Equal("Testing", info.Umgebung);
    }

    [Theory]
    [InlineData("")]
    [InlineData("   ")]
    [InlineData(null)]
    public async Task Aufgabe_ohne_Titel_wird_abgelehnt(string? titel)
    {
        var antwort = await _fabrik.CreateClient().PostAsJsonAsync("/api/aufgaben", new { titel }, TestContext.Current.CancellationToken);
        Assert.Equal(HttpStatusCode.BadRequest, antwort.StatusCode);
    }

    [Fact]
    public async Task Zu_langer_Titel_wird_abgelehnt()
    {
        var antwort = await _fabrik.CreateClient().PostAsJsonAsync("/api/aufgaben", new { titel = new string('x', 201) }, TestContext.Current.CancellationToken);
        Assert.Equal(HttpStatusCode.BadRequest, antwort.StatusCode);
    }

    [Theory]
    [InlineData(0)]
    [InlineData(4)]
    public async Task Ungueltige_Prioritaet_wird_abgelehnt(int prioritaet)
    {
        var antwort = await _fabrik.CreateClient().PostAsJsonAsync("/api/aufgaben", new { titel = "Test", prioritaet }, TestContext.Current.CancellationToken);
        Assert.Equal(HttpStatusCode.BadRequest, antwort.StatusCode);
    }

    [Fact]
    public async Task Fehlersimulation_ist_standardmaessig_aus()
    {
        var antwort = await _fabrik.CreateClient().GetAsync("/api/simulation/cpu", TestContext.Current.CancellationToken);
        Assert.Equal(HttpStatusCode.NotFound, antwort.StatusCode);
    }

    [Fact]
    public void Fehlende_Verbindungszeichenfolge_ist_ungueltig()
    {
        var leer = new Verbindungen();
        var ergebnisse = new List<ValidationResult>();
        var gueltig = Validator.TryValidateObject(leer, new ValidationContext(leer), ergebnisse, true);
        Assert.False(gueltig);
        Assert.Contains("ConnectionStrings__Todo", ergebnisse[0].ErrorMessage);
    }

    [Fact]
    public void Start_ohne_Verbindungszeichenfolge_scheitert()
    {
        using var fabrik = new ApiFabrik("");
        var fehler = Assert.ThrowsAny<Exception>(() => fabrik.CreateClient());
        Assert.Contains("ConnectionStrings__Todo", fehler.ToString());
    }

    private record Info(string Version, string Rechner, string Umgebung);
}
