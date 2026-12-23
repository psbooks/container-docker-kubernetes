# Übungen zu Kapitel 4: Container erstellen, starten und verwalten

Verweise auf Kapitel, Abschnitte und Abbildungen beziehen sich auf das Buch, Pfade auf die Wurzel des Repositorys. Im Buch stehen davon die Übungen 4.2, 4.3, 4.5. Lösungen: [`LOESUNGEN.md`](LOESUNGEN.md). (V) = Verständnis, (A) = Anwendung, (T) = Analyse und Transfer.

**Übung 4.1 (A)** – Einen Nginx-Container mit Namen im Hintergrund starten, stoppen, wieder starten und entfernen. Nach jedem Schritt die Ausgabe von `docker ps -a` festhalten und den Zustand benennen.

**Übung 4.2 (A)** – `laufzeitinfo` einmal ohne Argument und einmal mit `--fehler` starten. Beide Rückgabecodes auf zwei verschiedenen Wegen ermitteln.

**Übung 4.3 (A)** – Zwei Nginx-Container gleichzeitig betreiben, beide nur über `127.0.0.1` erreichbar, auf den Hostports 8081 und 8082. Nachweisen, dass beide antworten und dass jede Anfrage im Log des richtigen Containers erscheint.

**Übung 4.4 (V)** – Erklären, warum ein Paket, das per `docker exec` in einem Container installiert wurde, nach `docker rm` und einem neuen `docker run` desselben Images fehlt.

**Übung 4.5 (T)** – Ein Kollege meldet: „Der Container läuft, aber die Seite lädt nicht.“ Er schickt die Ausgaben von `docker ps` und `docker logs app`. Die Ursache finden und den Weg der Diagnose beschreiben.

```text
CONTAINER ID   IMAGE               COMMAND                  CREATED         STATUS         PORTS                    NAMES
3c1d9e0a7b52   meine-app:2.1       "dotnet MeineApp.dll"    5 minutes ago   Up 5 minutes   127.0.0.1:8080->80/tcp   app
```

```text
info: Microsoft.Hosting.Lifetime[14]
      Now listening on: http://[::]:8080
info: Microsoft.Hosting.Lifetime[0]
      Application started. Press Ctrl+C to shut down.
```

**Übung 4.6 (T)** – Die drei Befehle `docker container prune`, `docker system prune` und `docker system prune --volumes` danach bewerten, was sie jeweils löschen und welches Risiko dabei besteht.
