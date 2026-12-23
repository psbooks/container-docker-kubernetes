# Übungen zu Kapitel 25: CI/CD: vom Commit zum Deployment

Verweise auf Kapitel, Abschnitte und Abbildungen beziehen sich auf das Buch, Pfade auf die Wurzel des Repositorys. Im Buch stehen davon die Übungen 25.1, 25.4, 25.6. Lösungen: [`LOESUNGEN.md`](LOESUNGEN.md). (V) = Verständnis, (A) = Anwendung, (T) = Analyse und Transfer.

**Übung 25.1 (V)** – Die folgenden Schritte CI, Release oder Deployment zuordnen und die Reihenfolge begründen: Unit-Tests, Integrationstests, Schwachstellen-Scan, Image mit Versionsnummer taggen, Overlays rendern, Image veröffentlichen, Digest ins Overlay eintragen, Migration ausführen, API ausrollen, Abnahme.

**Übung 25.2 (A)** – Den Prüf-Job so erweitern, dass ein absichtlicher Fehler im Overlay `produktion-vorlage` den Lauf rot werden lässt, und zeigen, dass ein Pull Request mit diesem Fehler blockiert wird.

**Übung 25.3 (T)** – Ein Teammitglied möchte „ausnahmsweise“ ohne grüne Pipeline veröffentlichen, weil ein Test angeblich nur zufällig scheitert. Dagegen argumentieren und eine Alternative nennen.

**Übung 25.4 (A)** – Ein Release `v1.2.0` aus dem Hauptstand erzeugen, die Digests ins Overlay übernehmen und mit dem Standardablauf ausrollen. Die Übung setzt ein GitHub-Konto voraus. Ohne Konto lässt sich der Ablauf mit lokal gebauten Images nachstellen (`LOESUNGEN.md`).

**Übung 25.5 (T)** – Eine Strategie für Tags und Rollbacks der To-do-Anwendung entwerfen, die auch eine Migration enthält, die eine Spalte umbenennt.

**Übung 25.6 (T)** – Ein Workflow hat Schreibrechte für alle Jobs, nutzt ein persönliches Token, bindet einen Baustein mit `@main` ein und gibt in einem Schritt zur Fehlersuche ein Secret aus. Die Mängel benennen und korrigieren. Der Workflow liegt unter `uebungen/kap25/uebung-25-6/unsicher.yaml`.
