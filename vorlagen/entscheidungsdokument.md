# Entscheidungsdokument (Kapitel 26.11, Übung 26.5)

Ein Dokument je Entscheidung. Kurz halten: Wer es in einem Jahr liest, soll verstehen, warum es so ist, und erkennen, wann es neu zu bewerten ist.

**Titel:** `<kurze beschreibung der entscheidung>`
**Datum, Beteiligte:** `<datum>`, `<namen>`
**Status:** vorgeschlagen | entschieden | abgelöst durch `<verweis>`

## Kontext

Ausgangslage und Anforderungen. Was ist gegeben, was muss erfüllt sein, was ist ausdrücklich nicht gefordert?

## Optionen

Mindestens zwei, jeweils mit Vor- und Nachteilen.

| Option | Vorteile | Nachteile |
|---|---|---|
| `<option a>` | | |
| `<option b>` | | |

## Entscheidung

Die gewählte Option und die Begründung, bezogen auf die Anforderungen aus dem Kontext.

## Folgen

Was sich dadurch ändert, welche Nachteile bewusst in Kauf genommen werden und unter welchen Bedingungen die Entscheidung neu zu bewerten ist.

---

Beispiele aus dem Buch (Kapitel 26.11):

| Entscheidung | Begründung | Alternative |
|---|---|---|
| Same-Origin, Proxy im Frontend | kein CORS, keine Adresse im Frontend-Build | eigene Adresse für die API mit CORS |
| Migration als eigener Job | läuft genau einmal, unabhängig von der Zahl der API-Pods | Migration beim Start der API |
| Datenbank als StatefulSet im Cluster | lernt das Speichermodell, alles in einem Repository | verwaltete Datenbank außerhalb des Clusters |
| Gateway API mit Envoy Gateway | aktueller Standard, Rollentrennung | Ingress mit einem anderen Controller |
| Kustomize für die Anwendung | reines YAML, kleine Overlays | Helm-Chart für die eigene Anwendung |
| Pipeline ohne Clusterzugang | kleinere Angriffsfläche | Push-Deployment oder GitOps |
