# Lösungen zu Kapitel 5: Images und Registries verstehen

Aufgaben: [`AUFGABEN.md`](AUFGABEN.md).

**Übung 5.1** – Zerlegung mit Standardwerten:

| Name | Registry | Namensraum | Repository | Tag |
|---|---|---|---|---|
| `postgres:18` | `docker.io` | `library` | `postgres` | `18` |
| `nginx` | `docker.io` | `library` | `nginx` | `latest` |
| `mcr.microsoft.com/dotnet/sdk:10.0` | `mcr.microsoft.com` | `dotnet` | `sdk` | `10.0` |
| `ghcr.io/psbooks/laufzeitinfo:1.1.0` | `ghcr.io` | `psbooks` | `laufzeitinfo` | `1.1.0` |
| `grafana/grafana:12.0.0` | `docker.io` | `grafana` | `grafana` | `12.0.0` |

Bei `nginx` ist der Standard-Tag `latest` ein Hinweis darauf, dass hier eine feste Version fehlt.

**Übung 5.2** – Alle Schichten bis auf eine melden `Already exists`, im Test fünf von sechs. Das ASP.NET-Image baut auf dem Runtime-Image auf, und dessen Schichten liegen nach Abschnitt 5.2 schon auf dem Rechner. Neu ist nur die Schicht mit ASP.NET Core. Die Alpine-Variante ist gewählt, weil die Ubuntu-Varianten `runtime:10.0` und `aspnet:10.0` nach Projekt A meist schon vollständig vorhanden sind und dann nichts zu beobachten wäre. Danach lassen sich die drei Alpine-Images wieder entfernen: `docker image rm mcr.microsoft.com/dotnet/aspnet:10.0-alpine mcr.microsoft.com/dotnet/runtime:10.0-alpine mcr.microsoft.com/dotnet/runtime-deps:10.0-alpine`.

**Übung 5.3** – Den Digest zeigt `docker image inspect -f '{{index .RepoDigests 0}}' <image>`. Gestartet wird über den Digest mit `docker run <name>@sha256:<digest>`. Ein Tag ist lesbar und kann sich ändern, ein Digest ist unveränderlich. Im Alltag nennt man den Tag, im Betrieb legt man sich zusätzlich mit dem Digest fest, damit genau das geprüfte Image läuft.

**Übung 5.4** – Ein möglicher Entwurf: Jedes Image aus dem Hauptzweig bekommt die Commit-Kennung als Tag, jedes Release die Versionsnummer, etwa `1.2.0`. Test und Produktion verwenden dieselben Versionsnummern, keine eigenen Tags je Umgebung. In Produktion wird zusätzlich der Digest festgehalten. Tags werden nie überschrieben, und `latest` wird für Deployments nicht verwendet. Für die Rückkehr zu einer älteren Version genügt es, die alte Versionsnummer oder den alten Digest wieder einzutragen. Kapitel 25 setzt genau diese Strategie in der Pipeline um.

**Übung 5.5** – `docker buildx imagetools inspect ghcr.io/psbooks/laufzeitinfo:1.0.0` zeigt die Varianten `linux/amd64` und `linux/arm64`. Mit `docker run --platform linux/arm64 …` auf einem amd64-Rechner startet die andere Variante. Ist die Emulation eingerichtet (Anhang A.7), meldet die Ausgabe die fremde Architektur. Ohne Emulation erscheint `exec format error`.

**Übung 5.6** – Mit einer lokalen Registry auf Port 5000:

```bash
docker run -d --name registry -p 127.0.0.1:5000:5000 registry:3
docker tag ghcr.io/psbooks/laufzeitinfo:1.0.0 localhost:5000/lernen/laufzeitinfo:1.0.0
docker push localhost:5000/lernen/laufzeitinfo:1.0.0
docker image rm localhost:5000/lernen/laufzeitinfo:1.0.0
docker pull localhost:5000/lernen/laufzeitinfo:1.0.0
```

Der Digest, den `push` meldet, und der Digest nach `pull` sind identisch. Damit ist nachgewiesen, dass es dasselbe Image ist. Danach wird die Registry mit `docker rm -fv registry` wieder entfernt, `-v` nimmt das anonyme Volume mit den hochgeladenen Daten mit.

**Übung 5.7** – Das Passwort ist für jeden lesbar, der das Repository sieht, und bleibt im Verlauf, auch wenn es später gelöscht wird. Es gilt als bekannt und muss sofort geändert werden. Besser: ein Zugriffstoken mit minimalen Rechten statt des Kontopassworts, die Anmeldung über `docker login` mit einem Credential-Helper, und in Pipelines ein Secret der Plattform (Kapitel 25.3).
