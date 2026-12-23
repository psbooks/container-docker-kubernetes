# Lösungen zu Kapitel 11: Compose für Entwicklung und Betrieb

Aufgaben: [`AUFGABEN.md`](AUFGABEN.md).

**Übung 11.1** – `docker compose watch` im Projektordner. Eine Änderung in der Oberfläche wird in den Container übertragen und ist durch den Vite-Entwicklungsserver nach etwa einer Sekunde im Browser sichtbar. Eine Änderung an der API löst einen Neubau des Images und das Ersetzen des Containers aus, sichtbar im Log. Auf dem Testrechner dauerte das etwa eine halbe Minute.

**Übung 11.2** – Mit Override-Datei zeigt `docker compose config` für das Frontend das Build-Ziel `dev`, den eigenen Image-Namen `todo-frontend-dev`, die Ports des Vite-Entwicklungsservers und die Regeln unter `develop.watch`. Ohne Override-Datei (`docker compose -f compose.yaml config`) ist das Ziel die Laufzeit mit Nginx, und die Watch-Regeln fehlen. Jeder Unterschied ist eine Einstellung, die nur in der Entwicklung gelten soll.

**Übung 11.3** – Die Sicherung entsteht mit `docker compose --profile backup run --rm backup` im Ordner `backups/`. Eingespielt wird wie in Übung 10.5 mit `psql` in eine leere Datenbank, nachdem die vorhandenen Tabellen entfernt wurden.

**Übung 11.4** – Wird die Datenbank mit `docker compose stop db` angehalten, greift keine Bedingung, denn `depends_on` wirkt nur beim Start. Die Neustartrichtlinie greift auch nicht, denn die API ist nicht abgestürzt. Die Wiederholungslogik von Entity Framework Core versucht fehlgeschlagene Abfragen erneut und überbrückt kurze Ausfälle. Dauert der Ausfall länger, scheitern Anfragen mit einem Fehler, und nach dem Neustart der Datenbank funktioniert die API wieder, ohne selbst neu gestartet zu werden.

**Übung 11.5** – Erst sichern, dann den Quellstand 1.1.0 einspielen (Übung 10.6), in `.env` `TODO_VERSION=1.1.0` setzen, `docker compose -f compose.yaml build` und `docker compose -f compose.yaml up -d`, jeweils ohne Override-Datei (Kapitel 11.2). Migration, API und Frontend werden neu erstellt, die Datenbank bleibt. Zurück mit `TODO_VERSION=1.0.0-dev` in `.env` und `docker compose -f compose.yaml up -d`, die alten Images liegen noch vor. Die Migration meldet „No migrations were applied. The database is already up to date.“ Das Schema bleibt auf dem Stand 1.1.0 mit der Spalte für das Fälligkeitsdatum, denn das Migrations-Bundle der Version 1.0.0 kennt die neuere Migration nicht und lässt sie stehen. Die alte Version funktioniert trotzdem, weil die Migration abwärtskompatibel ist. Danach wieder `TODO_VERSION=1.1.0` eintragen (Kapitel 11.5), sonst baut ein späterer `build` den Quellstand 1.1.0 unter dem Tag `1.0.0-dev`.

**Übung 11.6** – Mängel, geordnet nach Risiko:

1. Die Datenbank ist mit `5432:5432` auf allen Schnittstellen veröffentlicht und damit aus dem Netz erreichbar. Korrektur: Port entfernen oder höchstens an `127.0.0.1` binden.
2. Das Passwort steht im Klartext in der Datei, die im Repository landet, und ist zudem schwach. Korrektur: Variable aus einer nicht versionierten `.env` oder ein Secret, starkes Passwort.
3. Der Webdienst läuft ausdrücklich als root. Korrektur: Zeile entfernen und einen Nicht-Root-Benutzer im Image verwenden.
4. Beide Images verwenden `latest`. Korrektur: feste Versionen.
5. Es fehlen Grenzen für Speicher und CPU.
6. Es fehlen weitere Härtungen wie `no-new-privileges` und `cap_drop: [ALL]` (Kapitel 11.6).

Eine andere Reihenfolge ist vertretbar, wenn sie begründet wird. Die veröffentlichte Datenbank mit Klartext-Passwort gehört aber nach vorn.

**Übung 11.7** – Compose läuft auf einem einzigen Rechner. Fällt er aus, ist die Anwendung weg, und die Anforderung ist nicht erfüllt. Für 200 Mitarbeitende reicht die Leistung eines Rechners vermutlich, die Verfügbarkeit nicht. Lösungen sind eine Orchestrierung über mehrere Rechner oder eine bewusste Entscheidung, das Risiko eines Ausfalls mit gutem Backup und einem schnellen Wiederaufbau zu tragen. Eine gute Antwort trennt Leistung und Verfügbarkeit.
