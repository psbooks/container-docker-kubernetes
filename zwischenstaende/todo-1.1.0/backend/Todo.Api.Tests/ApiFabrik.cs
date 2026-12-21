using Microsoft.AspNetCore.Hosting;
using Microsoft.AspNetCore.Mvc.Testing;

namespace Todo.Api.Tests;

/// <summary>Startet die API im Testprozess (ohne Container, ohne Netzwerkport).</summary>
public class ApiFabrik(string? verbindung) : WebApplicationFactory<Program>
{
    protected override void ConfigureWebHost(IWebHostBuilder builder)
    {
        builder.UseEnvironment("Testing");
        if (verbindung is not null) builder.UseSetting("ConnectionStrings:Todo", verbindung);
    }
}
