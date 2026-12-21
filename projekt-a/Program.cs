// Projekt A – LaufzeitInfo
// Gibt aus, in welcher Umgebung die Anwendung läuft.
//   (ohne Argument)  einmal ausgeben, Rückgabecode 0
//   --fehler         einmal ausgeben, Rückgabecode 1
//   --dauerhaft      alle zwei Sekunden ausgeben, bis SIGTERM oder Strg+C eintrifft
using System.Reflection;
using System.Runtime.InteropServices;

var version = Assembly.GetExecutingAssembly()
    .GetCustomAttribute<AssemblyInformationalVersionAttribute>()?.InformationalVersion ?? "unbekannt";
var begruessung = Environment.GetEnvironmentVariable("BEGRUESSUNG") ?? "Hallo aus LaufzeitInfo";

void Ausgeben()
{
    Console.WriteLine($"[{version}] {begruessung}");
    Console.WriteLine($"[{version}] Betriebssystem: {RuntimeInformation.OSDescription}");
    Console.WriteLine($"[{version}] .NET:           {RuntimeInformation.FrameworkDescription}");
    Console.WriteLine($"[{version}] Architektur:    {RuntimeInformation.ProcessArchitecture}");
    Console.WriteLine($"[{version}] Rechnername:    {Environment.MachineName}");
}

if (args.Contains("--dauerhaft"))
{
    using var beenden = new CancellationTokenSource();
    // SIGTERM (docker stop, Kubernetes) und SIGINT (Strg+C) abfangen und sauber beenden
    using var sigterm = PosixSignalRegistration.Create(PosixSignal.SIGTERM, ctx => { ctx.Cancel = true; beenden.Cancel(); });
    using var sigint = PosixSignalRegistration.Create(PosixSignal.SIGINT, ctx => { ctx.Cancel = true; beenden.Cancel(); });

    Ausgeben();
    try
    {
        while (true)
        {
            await Task.Delay(TimeSpan.FromSeconds(2), beenden.Token);
            Console.WriteLine($"[{version}] läuft auf {Environment.MachineName} – {DateTime.UtcNow:HH:mm:ss} UTC");
        }
    }
    catch (OperationCanceledException)
    {
        Console.WriteLine($"[{version}] Beende sauber");
    }
    return 0;
}

Ausgeben();
return args.Contains("--fehler") ? 1 : 0;
