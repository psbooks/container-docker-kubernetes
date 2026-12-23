# Lösungen zu Kapitel 16: Services und interne Kommunikation

Aufgaben: [`AUFGABEN.md`](AUFGABEN.md).

**Übung 16.1** – Mit `uebungen/kap16/api-demo.yaml`. Aus einem Diagnose-Pod im Namespace `uebung`:

```bash
kubectl -n uebung run diagnose --rm -it --image=alpine:3.24 --restart=Never -- sh
wget -qO- http://api-demo/api/info
wget -qO- http://api-demo.uebung/api/info
wget -qO- http://<cluster-ip>/api/info
```

Alle drei Wege erreichen den Service. Wiederholte Aufrufe, jeweils mit neuer Verbindung, zeigen beide Pod-Namen. Mit dem Namen und Namespace funktioniert der Aufruf auch aus anderen Namespaces. Danach wird das Beispiel mit `kubectl delete -f uebungen/kap16/api-demo.yaml` wieder entfernt.

**Übung 16.2** – Mit falschem Selektor hat der Service keine Endpunkte. Aufrufe des Services scheitern mit „Connection refused“ oder laufen ins Leere, obwohl die Pods laufen. Diagnosetreppe: Pods laufen, Name wird aufgelöst, aber `kubectl get endpointslices -l kubernetes.io/service-name=api-demo` zeigt keine Adressen. Vergleich von Selektor und Pod-Labels (`kubectl get pods --show-labels`) findet den Tippfehler.

**Übung 16.3** – Ein Service verteilt Verbindungen, nicht einzelne Anfragen. Ein Verbindungspool öffnet einige Verbindungen und verwendet sie lange wieder. Jede dieser Verbindungen wurde beim Öffnen einem Pod zugeordnet und bleibt bei ihm. Hält der Pool nur eine Verbindung, landen alle Anfragen beim selben Pod. Bei wenigen Verbindungen kann die Zuordnung sie ebenso alle auf einen Pod legen. Neue Pods, etwa nach einer Skalierung, bekommen erst etwas ab, wenn neue Verbindungen entstehen.

**Übung 16.4** – Reihenfolge nach Abschnitt 16.5: Namespace, Datenbank, warten, Migrations-Job, warten, API und Oberfläche. Danach `kubectl -n todo port-forward svc/frontend 8080:8080` und im Browser `http://localhost:8080`. Aufgaben lassen sich anlegen, die Oberfläche zeigt den Rechnernamen der API.

**Übung 16.5** – Das Deployment legt einen neuen Datenbank-Pod an. Er beginnt mit leerem Datenverzeichnis, denn die Daten lagen im Dateisystem des alten Pods. PostgreSQL legt eine neue, leere Datenbank an, ohne Schema. Die API antwortet mit dem Status 500, ihr Log meldet `relation "Aufgaben" does not exist`. Ursache ist das Provisorium „Datenbank ohne dauerhaften Speicher“. Nötig sind dauerhafter Speicher und ein StatefulSet (Kapitel 18), und nach einem solchen Verlust müsste die Migration erneut laufen.

**Übung 16.6** – In Compose ist ein Service ein Dienst, aus dem Container entstehen, und sein Name wird im Netzwerk des Projekts aufgelöst. In Kubernetes ist ein Service eine eigene Ressource mit stabiler Adresse und Namen, die auf eine wechselnde Gruppe von Pods zeigt, ausgewählt über Labels. Die To-do-Anwendung funktioniert in beiden, weil sie ihre Partner über Namen anspricht, `api` und `db`, und die Services im Cluster genau diese Namen tragen. Die Images brauchen deshalb keine Änderung.
