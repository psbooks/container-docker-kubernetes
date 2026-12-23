# Lösungen zu Kapitel 9: Mehrere Container mit Docker Compose betreiben

Aufgaben: [`AUFGABEN.md`](AUFGABEN.md).

**Übung 9.1** – Vorteile einer Compose-Datei: Sie beschreibt den gewünschten Zustand statt einer Befehlsfolge. Sie lässt sich wiederholt anwenden, ohne dass doppelte Container entstehen. Sie ist lesbar, versionierbar und zeigt alle Teile einer Anwendung an einer Stelle. Nicht leisten kann Compose die Verteilung auf mehrere Rechner und eine Hochverfügbarkeit bei Ausfall des Rechners. Auch Backups und Updates des Rechners selbst bleiben Handarbeit.

**Übung 9.2** – Die vier Fehler und ihre Korrektur:

1. Vor `environment` steht ein Tabulator. YAML erlaubt zum Einrücken nur Leerzeichen.
2. `depends_on` ist nur zwei Leerzeichen eingerückt und steht damit auf der Ebene der Dienste, als wäre es ein eigener Dienst. Es gehört mit vier Leerzeichen unter `web`.
3. Der Port gehört nach der Regel des Buchs in Anführungszeichen: `- "127.0.0.1:8080:80"`. YAML könnte Werte mit Doppelpunkten sonst falsch deuten.
4. `environment` erwartet eine Zuordnung oder eine Liste, keinen einzelnen Text. Richtig ist `environment: { TZ: Europe/Berlin }` oder als Liste `- TZ=Europe/Berlin`.

Korrigiert:

```yaml
services:
  web:
    image: nginx:1.30-alpine
    ports:
      - "127.0.0.1:8080:80"
    environment:
      TZ: Europe/Berlin
    depends_on:
      - db
  db:
    image: postgres:18
```

`docker compose config` meldet die Fehler einzeln, jeweils den ersten, den es findet. Nacheinander erscheinen:

```text
yaml: line 6: found a tab character that violates indentation
services.depends_on must be a mapping
services.web.environment must be a mapping
```

Der Port ohne Anführungszeichen erzeugt keine Meldung, die Angabe wird hier zufällig richtig gelesen. Er verstößt nur gegen die Regel des Buchs, die solche Fälle vermeidet. Nach allen Korrekturen gibt `docker compose config` die vollständige, normalisierte Datei aus.

**Übung 9.3** – Eine mögliche Übersetzung, auch unter `uebungen/kap09/loesung-9-3/`:

```yaml
services:
  web:
    image: nginx:1.30-alpine
    ports:
      - "127.0.0.1:8080:80"
  db:
    image: postgres:18
    environment:
      POSTGRES_PASSWORD: ${POSTGRES_PASSWORD:?POSTGRES_PASSWORD fehlt}
    volumes:
      - daten:/var/lib/postgresql
volumes:
  daten:
```

Entsprechungen: `docker network create` entfällt, weil Compose ein Netzwerk für das Projekt anlegt. `docker volume create` wird zum Eintrag unter `volumes`. `-p` wird zu `ports`, `-e` zu `environment`, `--name` ergibt sich aus Projekt- und Dienstname.

**Übung 9.4** – Ergebnis:

| Befehl | Container | Netzwerk | Volume | Aufgaben |
|---|---|---|---|---|
| `stop` | vorhanden, gestoppt | vorhanden | vorhanden | erhalten |
| `down` | entfernt | entfernt | vorhanden | erhalten |
| `down -v` | entfernt | entfernt | entfernt | verloren |

**Übung 9.5** – Mit `${POSTGRES_PASSWORD:?POSTGRES_PASSWORD fehlt}` bricht `docker compose config` ohne `.env` mit der Meldung „POSTGRES_PASSWORD fehlt“ ab. Mit einer `.env`, die den Wert enthält, setzt es ihn in die Ausgabe ein.

**Übung 9.6** – `depends_on` ohne Bedingung wartet nur, bis der Container der Datenbank gestartet ist, nicht bis PostgreSQL Verbindungen annimmt. Beim ersten Start mit leerem Volume legt PostgreSQL erst die Datenbank an, das dauert, und die API scheitert in dieser Zeit. Beim zweiten `up` ist die Datenbank schon da und schnell bereit. Lösung: eine Gesundheitsprüfung mit `pg_isready -h 127.0.0.1` für die Datenbank und `depends_on` mit `condition: service_healthy` (Kapitel 9.7). Ohne `-h` gälte die Datenbank schon während der Einrichtung als gesund, und der Fehler bliebe bestehen.

**Übung 9.7** – Entwicklungsumgebung für ein Team: gut geeignet, genau dafür ist Compose gemacht. Vereinswebsite auf einem gemieteten Server: geeignet, wenn Backups, Updates des Servers und ein Neustart nach dem Hochfahren geregelt sind. Online-Shop mit Lastspitzen, der nicht ausfallen darf: nicht geeignet. Compose läuft auf einem Rechner, der ein einzelner Ausfallpunkt ist, und skaliert nicht automatisch. Dafür braucht es eine Orchestrierung (Kapitel 12).
