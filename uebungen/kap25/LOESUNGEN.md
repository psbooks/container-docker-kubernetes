# Lösungen zu Kapitel 25: CI/CD: vom Commit zum Deployment

Aufgaben: [`AUFGABEN.md`](AUFGABEN.md).

**Übung 25.1** – CI: Unit-Tests, Integrationstests, Overlays rendern und prüfen. Release: Image mit Versionsnummer taggen, Image veröffentlichen, Schwachstellen-Scan. Deployment: Digest ins Overlay eintragen, Migration ausführen, API ausrollen, Abnahme. Die Reihenfolge folgt zwei Regeln: Prüfungen vor der Veröffentlichung und Freigabe, und die Migration vor der API. Dass der Scan erst nach dem Veröffentlichen läuft, ist in der Beispielpipeline so, weil er das veröffentlichte Image per Digest prüft. Freigegeben ist es erst danach.

**Übung 25.2** – Der Job `pruefen` prüft `produktion-vorlage` bereits. Ein Fehler wie `replicas: drei` in einem Patch des Overlays lässt kubeconform mit Rückgabecode 1 enden. Der Pull Request zeigt einen roten Lauf. Ist in den Einstellungen des Repositorys festgelegt, dass der Job bestanden sein muss, lässt sich der Pull Request nicht zusammenführen.

**Übung 25.3** – Argumente: Ohne grüne Pipeline ist unbekannt, ob die Änderung funktioniert. Ein „zufällig“ scheiternder Test ist entweder ein echter Fehler oder ein unzuverlässiger Test, und beides gehört behoben. Eine Ausnahme schafft einen Präzedenzfall und macht die Pipeline wertlos. Alternativen: den Test reparieren, die Änderung zurücknehmen oder den Test mit Begründung und Ticket vorübergehend deaktivieren, sodass es sichtbar und nachvollziehbar bleibt.

**Übung 25.4** – `git tag v1.2.0 && git push origin v1.2.0` startet den Release-Workflow. Der Tag gehört auf den Hauptstand, der die API 1.2.0 enthält, denn der Workflow baut den Code, auf den der Tag zeigt, und übernimmt die Versionsnummer aus dem Tag. Ein Tag mit einer anderen Versionsnummer würde ein Image mit falscher Aufschrift erzeugen. Das Suffix des Migrations-Jobs bleibt `-1-2-0`, die Abnahme liest daraus die erwartete Version, weil Images per Digest keinen Tag haben. Aus der Zusammenfassung des Laufs den Befehl mit `kustomize edit set image` übernehmen, im Overlay ausführen, die Änderung prüfen und ins Repository bringen. Danach `bash todo/k8s/ausrollen.sh` und `bash todo/k8s/abnahme.sh`. Ohne GitHub-Konto lässt sich der Ablauf lokal mit selbst gebauten Images nachstellen, die mit `kind load` in den Cluster kommen.

**Übung 25.5** – Ein Entwurf: Images aus dem Hauptzweig mit Commit-Kennung, Releases mit Versionsnummer, im Overlay immer Digests. Rollback heißt: den vorherigen Digest wieder eintragen. Die Umbenennung einer Spalte wird auf mehrere Releases verteilt. Release n+1 legt die neue Spalte an und kopiert die Daten. Die Anwendung schreibt in beide Spalten und liest weiter aus der alten, denn Pods der Version n schreiben während des Rollouts und nach einem Rollback nur dorthin. Ein Rollback auf n bleibt möglich. Release n+2 kopiert noch einmal alle Werte, liest aus der neuen Spalte und schreibt weiter in beide, sodass ein Rollback auf n+1 möglich bleibt. Release n+3 entfernt die alte Spalte. Ein Rollback geht danach nur noch auf n+2. Vor jeder Migration steht ein Backup.

**Übung 25.6** – Mängel und Korrekturen:

- Schreibrechte für alle Jobs: oben `permissions: contents: read`, Schreibrechte nur im Job, der veröffentlicht.
- Persönliches Token: durch `GITHUB_TOKEN` ersetzen, das persönliche Token widerrufen.
- Baustein mit `@main`: auf eine vollständige Commit-Kennung festlegen.
- Secret im Log: Ausgabe entfernen. Das Secret gilt als offengelegt und muss sofort ersetzt werden, auch wenn die Plattform es maskiert hat.
- Zusätzlich veröffentlicht der Workflow mit dem Tag `latest`, ohne Tests und ohne Scan. Besser: Commit-Kennung oder Versionsnummer als Tag und vorgeschaltete Prüfungen wie in Kapitel 25.6.
