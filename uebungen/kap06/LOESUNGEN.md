# Lösungen zu Kapitel 6: Eigene Images mit Dockerfiles bauen

Aufgaben: [`AUFGABEN.md`](AUFGABEN.md).

**Übung 6.1** – Zum Dockerfile aus Abschnitt 6.7:

- `FROM … AS build`: wählt das SDK-Image als Grundlage der Build-Stufe. Build-Zeit.
- `ARG TARGETARCH`, `ARG VERSION`: Build-Argumente. Build-Zeit.
- `WORKDIR /src`: Arbeitsverzeichnis für die folgenden Anweisungen. Build-Zeit.
- `COPY LaufzeitInfo.csproj packages.lock.json ./`: kopiert zuerst nur Projektdatei und Lockfile, damit der folgende Restore im Cache landet. Build-Zeit.
- `RUN … dotnet restore --locked-mode`: lädt die Abhängigkeiten genau nach Lockfile. Build-Zeit.
- `COPY . .`, `RUN dotnet publish …`: kopiert den Code und erzeugt die Programmdateien. Build-Zeit.
- `FROM … runtime:10.0 AS final`: neue Stufe auf dem Runtime-Image. Build-Zeit.
- `LABEL`: Metadaten. Build-Zeit, sichtbar im fertigen Image.
- `WORKDIR /app`: legt das Arbeitsverzeichnis fest, auch für den späteren Container.
- `COPY --from=build`: holt die Programmdateien aus der ersten Stufe. Build-Zeit.
- `USER $APP_UID`: Benutzer, mit dem der Container läuft. Laufzeit.
- `ENTRYPOINT [...]`: Programm, das beim Start läuft. Laufzeit.

**Übung 6.2** – Version 1 basiert auf dem SDK-Image, ist deutlich größer und läuft als root. Version 3 ist ein Mehrstufen-Build auf dem Runtime-Image, deutlich kleiner und läuft als Benutzer `app` mit der Kennung 1654. Nach einer Änderung im Code baut Version 1 alles neu. Version 3 übernimmt den Restore aus dem Cache und ist deshalb schneller. Größe zeigt `docker image ls`, den Benutzer `docker run --rm --entrypoint id <image>`. Die Ausgabe von `laufzeitinfo` selbst nennt den Benutzer nicht.

**Übung 6.3** – Ohne `.dockerignore` meldet der Build einen größeren Kontext, und `docker run --rm --entrypoint cat <image> /app/.env` bzw. ein Blick ins Image zeigt die Datei. Mit `.dockerignore` fehlt sie. Der Nachweis gelingt am einfachsten in Version 1, in der alle Dateien des Kontexts im Image landen.

**Übung 6.4** – Das Vorgehen ist unsicher. Jede `RUN`-Anweisung erzeugt eine eigene Schicht, und das Löschen in einer späteren Schicht entfernt die Datei nur aus der Ansicht, nicht aus der früheren Schicht. Außerdem stehen Build-Argumente in der Historie des Images, sichtbar mit `docker history`. Besser ist ein Build-Secret (`RUN --mount=type=secret,…`), das nur während des einen Befehls verfügbar ist und nie in einer Schicht landet. Das Token gilt als offengelegt und muss widerrufen werden.

**Übung 6.5** – Ohne `exec` ist die Shell PID 1. Sie reicht SIGTERM nicht an das Programm weiter, und PID 1 ignoriert Signale ohne eigene Behandlung. `docker stop` wartet zehn Sekunden und beendet dann mit SIGKILL, Rückgabecode 137. Mit `exec` ersetzt das Programm die Shell und ist selbst PID 1. Es empfängt SIGTERM, meldet „Beende sauber“ und endet nach weniger als einer Sekunde mit 0.

**Übung 6.6** – Die drei Fehler:

1. `COPY --from=build /app/out .` passt nicht zum Ausgabepfad. `publish` schreibt nach `/app/publish`. Korrektur: `COPY --from=build /app/publish .`
2. Die letzte Stufe basiert auf dem SDK-Image. Für die Laufzeit genügt `mcr.microsoft.com/dotnet/runtime:10.0`, das kleiner ist und weniger Angriffsfläche bietet.
3. `ENTRYPOINT` steht in der Shell-Form. Signale erreichen die Anwendung nicht. Korrektur: `ENTRYPOINT ["dotnet", "LaufzeitInfo.dll"]`.

Wer zusätzlich `USER $APP_UID` ergänzt, verbessert das Dockerfile weiter. Das ist aber kein Fehler im Sinne der Aufgabe, die Datei würde auch ohne diese Zeile funktionieren.
