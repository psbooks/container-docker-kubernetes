# Lösungen zu Kapitel 10: Die To-do-Anwendung mit Compose betreiben

Aufgaben: [`AUFGABEN.md`](AUFGABEN.md).

**Übung 10.1** – Der Browser schickt `PUT /api/aufgaben/<id>/erledigt` an `127.0.0.1:8080` auf dem Host. Docker leitet an den Frontend-Container weiter, wo Nginx auf Port 8080 lauscht. Nginx erkennt den Pfad `/api/` und leitet an `http://api:8080` weiter. Der Name `api` wird über das DNS des Compose-Netzwerks aufgelöst. Die API ändert den Datensatz über Entity Framework Core und verbindet sich dafür mit `db:5432`. Die Antwort geht denselben Weg zurück.

**Übung 10.2** – Jede Zeile wird ihrem Konzept zugeordnet, etwa `image` und Tag zu Kapitel 5.4, `build` und `target` zu Kapitel 6 und 10.3, `ports` zu Kapitel 4.6, `environment` mit Variablen zu Kapitel 9.8, `volumes` zu Kapitel 7, `depends_on` mit Bedingungen und `healthcheck` zu Kapitel 9.7 (die Parameter der Gesundheitsprüfung vertieft Kapitel 11.3) und der Name des Dienstes als DNS-Name zu Kapitel 8. Eine vollständige Lösung geht die Datei Zeile für Zeile durch.

**Übung 10.3** – Die vier Wege aus der Tabelle in Abschnitt 10.5: Migration beim Start der API: Drei Instanzen starten gleichzeitig und versuchen alle zu migrieren. Entity Framework Core lässt sie über eine Sperre in der Datenbank nacheinander arbeiten, sodass jede Instanz beim Start auf die anderen wartet, und die API braucht dafür Rechte, das Schema zu ändern. `dotnet ef database update` im Container: braucht SDK und Werkzeuge im Laufzeit-Image und muss trotzdem von jemandem genau einmal angestoßen werden. SQL-Skript mit `psql`: transparent, aber auch hier muss der Ablauf selbst dafür sorgen, dass es einmal und vor dem Start der neuen Instanzen läuft. Migrations-Bundle als eigener Schritt: läuft genau einmal vor dem Rollout, unabhängig von der Zahl der Instanzen, und nur dieser Schritt braucht Rechte am Schema. Das ist der Weg des Buchs.

**Übung 10.4** – Die drei Fehler zeigen sich nacheinander, denn jeder verdeckt den nächsten. In der Reihenfolge, in der sie beim ersten Start auffallen:

| Fehler | Symptom | Entscheidende Logzeile | Korrektur |
|---|---|---|---|
| Migration mit `depends_on: [db]` ohne Bedingung | `up` meldet `service "migration" didn't complete successfully: exit 1`, API und Frontend bleiben im Zustand `Created` | Log der Migration endet mit `Failed to connect to 172.19.0.2:5432` | `db: { condition: service_healthy }` |
| Schlüssel `ConnectionStrings__TodoDb` statt `ConnectionStrings__Todo` | API startet immer wieder neu | `OptionsValidationException: … 'ConnectionStrings:Todo fehlt (Umgebungsvariable ConnectionStrings__Todo).'` | Schlüssel in `compose.yaml` berichtigen |
| Proxy in `nginx.conf` auf `api:8081` | Oberfläche liefert 200, `/api/aufgaben` liefert `502 Bad Gateway` | Log des Frontends: `connect() failed (111: Connection refused) while connecting to upstream, … upstream: "http://172.19.0.3:8081/api/aufgaben"` | Port auf 8080, Frontend neu starten |

Nach allen drei Korrekturen liefert `http://127.0.0.1:8081/api/aufgaben` den Status 200. Die Aufgabe nutzt Port 8081, damit sie nicht mit der laufenden To-do-Anwendung aus `todo/` um Port 8080 konkurriert. Zum Schluss wird sie im Ordner der Aufgabe mit `docker compose down -v` entfernt, sonst starten ihre Container wegen `restart: unless-stopped` nach jedem Neustart des Rechners wieder. Der korrigierte Stand liegt unter `uebungen/kap10/loesung-10-4/`. Die Adressen in den Meldungen unterscheiden sich von Lauf zu Lauf. Ob der erste Fehler auffällt, hängt davon ab, wie schnell die Datenbank bereit ist. Auf einem schnellen Rechner kann die Migration zufällig gelingen, und der Fehler bleibt bis zum nächsten Start mit leerer Datenbank verborgen. Genau das macht ihn tückisch.

**Übung 10.5** – Vor dem letzten Versuch:

```bash
docker compose exec -T db pg_dump -U todo todo > sicherung.sql
docker compose down -v
docker compose up -d --wait
docker compose exec -T db psql -U todo -d todo -c 'DROP TABLE IF EXISTS "Aufgaben", "__EFMigrationsHistory";'
docker compose exec -T db psql -U todo -d todo < sicherung.sql
```

Nach `down -v` und `up` hat die Migration ein leeres Schema angelegt. Die Tabellen werden vor dem Einspielen entfernt, weil die Sicherung sie selbst anlegt. Danach sind die Aufgaben zurück. Benutzername und Datenbankname richten sich nach der eigenen `.env`.

**Übung 10.6** – Den Stand aus `zwischenstaende/todo-1.1.0` übernehmen (`cp -r ../zwischenstaende/todo-1.1.0/backend ../zwischenstaende/todo-1.1.0/frontend .` im Ordner `todo/`), in `.env` `TODO_VERSION=1.1.0` setzen, damit das neue Image eine eigene Versionsnummer bekommt, mit `docker compose build` neu bauen und mit `docker compose up -d` starten. Die Migration meldet nur die neue Änderung `Faelligkeit`. Vorhandene Aufgaben bleiben erhalten, ihr Fälligkeitsdatum ist leer. Neue Aufgaben können eines bekommen. Vor dem Update wird eine Sicherung angelegt.
