# Lösungen zu Kapitel 12: Einführung in die Container-Orchestrierung

Aufgaben: [`AUFGABEN.md`](AUFGABEN.md).

**Übung 12.1** – Ein Thermostat: Gewünscht sind 21 Grad, gemessen werden 19, also heizt er, bis Ist und Soll übereinstimmen, und prüft danach weiter. Übertragen: Gewünscht sind drei Instanzen der API. Fällt eine aus, misst die Orchestrierung zwei und startet eine neue. Der Abgleich läuft fortlaufend, nicht einmalig.

**Übung 12.2** – Zuordnung:

1. Schrittweise Updates und Rückkehr zur vorigen Version.
2. Verteilung auf mehrere Nodes und Ersatz bei Ausfall eines Nodes. Bei einer geplanten Wartung verlegt Kubernetes die Instanzen geordnet auf andere Nodes.
3. Ressourcen zuteilen und begrenzen.
4. Stabile Namen trotz wechselnder Instanzen.
5. Fehlerhafte Instanzen erkennen und ersetzen, auch wenn sie laufen, aber nicht antworten.

**Übung 12.3** – Handwerksbetrieb mit einer internen Anwendung: Kubernetes ist zu aufwendig. Alternative: Compose auf einem Server oder ein verwalteter Dienst für Container. Softwarehaus mit 30 Diensten: Kubernetes ist sinnvoll, am besten als verwaltetes Angebot eines Anbieters, damit der Betrieb der Control Plane entfällt. Schulträger mit einer Lernplattform für 40 Schulen: kommt auf die eigene Betriebskapazität an. Mit eigenem Team ist Kubernetes sinnvoll, sonst ist eine fertig betriebene Plattform oder ein Dienstleister die bessere Wahl. Bewertet wird die Begründung, vor allem der Blick auf den Aufwand für den Betrieb.

**Übung 12.4** – Ein kind-Cluster auf einem Laptop könnte Montag (mehr Instanzen), Dienstag (hängende Instanz ersetzen), Mittwoch (Update ohne Unterbrechung) und Freitag (Zugangsdaten zentral wechseln) verhindern. Donnerstag nicht: Fällt der Laptop aus, fallen alle Nodes aus, denn sie sind nur Container auf demselben Rechner.

**Übung 12.5** – Beispiele: Ein **Service** ist in Compose ein Dienst mit Containern, in Kubernetes eine stabile Adresse vor einer Gruppe von Pods. Ein **Volume** ist bei Docker ein Speicherort, in Kubernetes ein Eintrag im Pod, hinter dem sehr unterschiedliche Speicherarten stecken können, bis hin zu PersistentVolumes. Ein **Neustart** ist bei Compose eine Richtlinie für einen Container, in Kubernetes gibt es Neustarts von Containern durch das kubelet und Ersetzen ganzer Pods durch Controller, gesteuert unter anderem durch Probes statt durch eine Gesundheitsprüfung im Image.
