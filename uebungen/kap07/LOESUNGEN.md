# Lösungen zu Kapitel 7: Daten in Containern speichern

Aufgaben: [`AUFGABEN.md`](AUFGABEN.md).

**Übung 7.1** – Die Datei liegt in der beschreibbaren Ebene des Containers. Diese Ebene gehört zum Container und bleibt beim Stoppen und Starten erhalten. `docker rm` löscht den Container samt Ebene. Ein neuer Container aus demselben Image bekommt eine neue, leere Ebene. Beispiel: `docker run --name test alpine:3.24 sh -c 'echo hallo > /notiz.txt'`, danach `docker start -a test` und `docker cp test:/notiz.txt - | tar -xO` zeigen die Datei (`docker cp` mit `-` gibt ein tar-Archiv aus). Nach `docker rm test` und einem neuen `docker run` ist sie weg.

**Übung 7.2** – Mit einem eigenen Named Volume am Pfad für PostgreSQL 18. Volume und Container bekommen eigene Namen, damit der Container `pg` aus dem Text und sein Volume `pgdaten` unberührt bleiben, denn zwei Datenbankserver dürfen nie dasselbe Datenverzeichnis nutzen:

```bash
docker volume create uebung-pg
docker run -d --name uebung-db -e POSTGRES_PASSWORD=geheim -v uebung-pg:/var/lib/postgresql postgres:18
until docker exec uebung-db pg_isready -h 127.0.0.1 -U postgres -q; do sleep 1; done
docker exec uebung-db psql -U postgres -c "CREATE TABLE notizen (text text); INSERT INTO notizen VALUES ('bleibt');"
docker rm -f uebung-db
docker run -d --name uebung-db -e POSTGRES_PASSWORD=geheim -v uebung-pg:/var/lib/postgresql postgres:18
until docker exec uebung-db pg_isready -h 127.0.0.1 -U postgres -q; do sleep 1; done
docker exec uebung-db psql -U postgres -c "SELECT * FROM notizen;"
```

Die Abfrage nach dem Ersetzen zeigt die Zeile. Zwischen dem Start und der ersten Abfrage braucht die Datenbank einige Sekunden, die Schleife mit `pg_isready` wartet darauf. Ein typischer Fehler ist der alte Pfad `/var/lib/postgresql/data`, mit dem PostgreSQL 18 nicht startet (Kapitel 7.5).

**Übung 7.3** – Vergleich:

| Merkmal | Named Volume | Bind Mount |
|---|---|---|
| Lebenszyklus | unabhängig vom Container, löschen mit `docker volume rm` | Verzeichnis auf dem Host, unabhängig von Docker |
| Speicherort | von Docker verwaltet | beliebiger Pfad auf dem Host |
| Verhalten am Zielpfad | ein leeres Volume wird mit dem Inhalt des Images vorbefüllt | verdeckt den Inhalt des Images am Zielpfad |
| Rechte | Docker legt das Volume passend an | es gelten die Rechte des Hosts, oft Konflikte bei Nicht-Root |

**Übung 7.4** – Benutzerkonten in einer Datenbank mit Named Volume. Profilbilder in einem Named Volume oder einem Objektspeicher. Die Konfigurationsdatei als schreibgeschützter Bind Mount, im Cluster später als ConfigMap. Temporäre Exportdateien in der beschreibbaren Ebene oder einem temporären Volume. Logs auf die Standardausgabe. Entscheidend ist die Begründung über die Lebensdauer der Daten.

**Übung 7.5** – Das offizielle PostgreSQL-Image legt Benutzer und Passwort nur beim ersten Start an, wenn das Datenverzeichnis leer ist. Danach liest es `POSTGRES_PASSWORD` nicht mehr. Die Datenbank kennt noch das alte Passwort, die Anwendung verwendet das neue. Lösungen: das Passwort in der Datenbank mit `ALTER USER … PASSWORD …` ändern und danach die Konfiguration anpassen, oder, nur bei Testdaten, das Volume löschen und neu anlegen.

**Übung 7.6** – Sichern, löschen, wiederherstellen:

```bash
docker exec uebung-db pg_dump -U postgres -t notizen > notizen.sql
docker rm -f uebung-db && docker volume rm uebung-pg
docker run -d --name uebung-db -e POSTGRES_PASSWORD=geheim -v uebung-pg:/var/lib/postgresql postgres:18
until docker exec uebung-db pg_isready -h 127.0.0.1 -U postgres -q; do sleep 1; done
docker exec -i uebung-db psql -U postgres < notizen.sql
docker exec uebung-db psql -U postgres -c "SELECT * FROM notizen;"
```

Vor dem Einspielen muss die neue Datenbank bereit sein, darauf wartet die Schleife mit `pg_isready`. Zum Schluss werden Container, Volume und Sicherungsdatei der Übungen entfernt: `docker rm -f uebung-db`, `docker volume rm uebung-pg`, `rm notizen.sql`.

**Übung 7.7** – Ein gutes Konzept enthält: eine tägliche logische Sicherung mit `pg_dump`, mehrere Generationen, etwa sieben tägliche und vier wöchentliche, einen Speicherort außerhalb des Rechners, auf dem die Datenbank läuft, eine Verschlüsselung, wenn die Sicherung auswärts liegt, einen regelmäßigen Test der Wiederherstellung, etwa monatlich in eine leere Datenbank, und eine benannte verantwortliche Person. Ein Konzept ohne Wiederherstellungstest ist unvollständig.
