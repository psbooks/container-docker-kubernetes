# Übungen zu Kapitel 6: Eigene Images mit Dockerfiles bauen

Verweise auf Kapitel, Abschnitte und Abbildungen beziehen sich auf das Buch, Pfade auf die Wurzel des Repositorys. Im Buch stehen davon die Übungen 6.2, 6.5, 6.6. Lösungen: [`LOESUNGEN.md`](LOESUNGEN.md). (V) = Verständnis, (A) = Anwendung, (T) = Analyse und Transfer.

**Übung 6.1 (V)** – Für das Dockerfile aus Abschnitt 6.7 jede Anweisung erklären und angeben, ob sie zur Build-Zeit oder zur Laufzeit wirkt.

**Übung 6.2 (A)** – Projekt A in Version 1 und Version 3 bauen. Größe und Benutzer vergleichen, dann eine Zeile im Code ändern, beide neu bauen und die Dauer des Schritts `dotnet publish` vergleichen (Abschnitt 6.5).

**Übung 6.3 (A)** – Im Projektverzeichnis eine Datei `.env` mit einem Testwert anlegen und die `.dockerignore` zunächst entfernen. Nachweisen, dass die Datei im Image landet. Danach die `.dockerignore` wiederherstellen und nachweisen, dass sie fehlt.

**Übung 6.4 (T)** – In einem Dockerfile wird ein Zugriffstoken per `ARG` übergeben, in einem `RUN`-Befehl verwendet und in einem späteren `RUN`-Befehl mit `rm` gelöscht. Das Vorgehen bewerten und eine bessere Lösung nennen.

**Übung 6.5 (A)** – Das Signal-Experiment aus Abschnitt 6.8 durchführen. Dauer und Rückgabecode beider Varianten festhalten und erklären.

**Übung 6.6 (T)** – Das folgende Dockerfile enthält drei Fehler. Sie finden, erklären und korrigieren. Die Datei liegt auch unter `uebungen/kap06/uebung-6-6/`.

```dockerfile
FROM mcr.microsoft.com/dotnet/sdk:10.0 AS build
WORKDIR /src
COPY . .
RUN dotnet publish -c Release -o /app/publish

FROM mcr.microsoft.com/dotnet/sdk:10.0
WORKDIR /app
COPY --from=build /app/out .
ENTRYPOINT dotnet LaufzeitInfo.dll
```
