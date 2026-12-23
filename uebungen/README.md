# Übungen

Diese Sammlung enthält alle Übungen zum Buch mit Lösungen. Im Buch steht je Kapitel eine Auswahl unter denselben Nummern. Die Ordner enthalten außerdem die Dateien, Fehlerfälle und Lösungsstände, auf die Aufgaben und Kapitel verweisen.

Was eine Übung zusätzlich anlegt, wird danach wieder entfernt: Container mit `docker rm -f`, Compose-Projekte mit `docker compose down`, Ressourcen im Namespace `uebung` mit `kubectl delete -f <datei>` und Helm-Releases mit `helm uninstall`. Bei Aufgaben vom Typ T gibt es oft mehrere gut begründbare Antworten.

| Kapitel | Thema | Aufgaben | Lösungen | Im Buch |
|---|---|---|---|---|
| 1 | Warum Container? | [5 Aufgaben](kap01/AUFGABEN.md) | [Lösungen](kap01/LOESUNGEN.md) | 1.1, 1.3 |
| 2 | Virtualisierung und Containerisierung | [5 Aufgaben](kap02/AUFGABEN.md) | [Lösungen](kap02/LOESUNGEN.md) | 2.2, 2.4 |
| 3 | Docker kennenlernen und einrichten | [5 Aufgaben](kap03/AUFGABEN.md) | [Lösungen](kap03/LOESUNGEN.md) | 3.1, 3.4, 3.5 |
| 4 | Container erstellen, starten und verwalten | [6 Aufgaben](kap04/AUFGABEN.md) | [Lösungen](kap04/LOESUNGEN.md) | 4.2, 4.3, 4.5 |
| 5 | Images und Registries verstehen | [7 Aufgaben](kap05/AUFGABEN.md) | [Lösungen](kap05/LOESUNGEN.md) | 5.1, 5.3, 5.6 |
| 6 | Eigene Images mit Dockerfiles bauen | [6 Aufgaben](kap06/AUFGABEN.md) | [Lösungen](kap06/LOESUNGEN.md) | 6.2, 6.5, 6.6 |
| 7 | Daten in Containern speichern | [7 Aufgaben](kap07/AUFGABEN.md) | [Lösungen](kap07/LOESUNGEN.md) | 7.2, 7.4, 7.6 |
| 8 | Container über Netzwerke verbinden | [5 Aufgaben](kap08/AUFGABEN.md) | [Lösungen](kap08/LOESUNGEN.md) | 8.2, 8.4, 8.5 |
| 9 | Mehrere Container mit Docker Compose betreiben | [7 Aufgaben](kap09/AUFGABEN.md) | [Lösungen](kap09/LOESUNGEN.md) | 9.2, 9.4, 9.6 |
| 10 | Die To-do-Anwendung mit Compose betreiben | [6 Aufgaben](kap10/AUFGABEN.md) | [Lösungen](kap10/LOESUNGEN.md) | 10.4, 10.5, 10.6 |
| 11 | Compose für Entwicklung und Betrieb | [7 Aufgaben](kap11/AUFGABEN.md) | [Lösungen](kap11/LOESUNGEN.md) | 11.4, 11.5, 11.6 |
| 12 | Einführung in die Container-Orchestrierung | [5 Aufgaben](kap12/AUFGABEN.md) | [Lösungen](kap12/LOESUNGEN.md) | 12.2, 12.3 |
| 13 | Kubernetes-Architektur und Arbeitsweise | [7 Aufgaben](kap13/AUFGABEN.md) | [Lösungen](kap13/LOESUNGEN.md) | 13.1, 13.3, 13.4 |
| 14 | Pods als kleinste Ausführungseinheit | [6 Aufgaben](kap14/AUFGABEN.md) | [Lösungen](kap14/LOESUNGEN.md) | 14.1, 14.2, 14.3 |
| 15 | Deployments, ReplicaSets und Jobs | [6 Aufgaben](kap15/AUFGABEN.md) | [Lösungen](kap15/LOESUNGEN.md) | 15.1, 15.3, 15.6 |
| 16 | Services und interne Kommunikation | [6 Aufgaben](kap16/AUFGABEN.md) | [Lösungen](kap16/LOESUNGEN.md) | 16.1, 16.2, 16.5 |
| 17 | Konfiguration und Secrets | [6 Aufgaben](kap17/AUFGABEN.md) | [Lösungen](kap17/LOESUNGEN.md) | 17.1, 17.4, 17.6 |
| 18 | Persistente Daten in Kubernetes | [7 Aufgaben](kap18/AUFGABEN.md) | [Lösungen](kap18/LOESUNGEN.md) | 18.2, 18.6, 18.7 |
| 19 | Anwendungen von außen erreichbar machen | [7 Aufgaben](kap19/AUFGABEN.md) | [Lösungen](kap19/LOESUNGEN.md) | 19.1, 19.2, 19.3 |
| 20 | Health Checks, Graceful Shutdown und Selbstheilung | [6 Aufgaben](kap20/AUFGABEN.md) | [Lösungen](kap20/LOESUNGEN.md) | 20.2, 20.3, 20.4 |
| 21 | Ressourcen, Skalierung und Leistungsgrenzen | [6 Aufgaben](kap21/AUFGABEN.md) | [Lösungen](kap21/LOESUNGEN.md) | 21.2, 21.3, 21.4 |
| 22 | Beobachten, Diagnostizieren und Fehler beheben | [7 Aufgaben](kap22/AUFGABEN.md) | [Lösungen](kap22/LOESUNGEN.md) | 22.3, 22.4, 22.6 |
| 23 | Sicherheit von Containern und Kubernetes | [6 Aufgaben](kap23/AUFGABEN.md) | [Lösungen](kap23/LOESUNGEN.md) | 23.1, 23.4, 23.5 |
| 24 | Wiederverwendbare Deployments mit Kustomize und Helm | [6 Aufgaben](kap24/AUFGABEN.md) | [Lösungen](kap24/LOESUNGEN.md) | 24.1, 24.3, 24.4 |
| 25 | CI/CD: vom Commit zum Deployment | [6 Aufgaben](kap25/AUFGABEN.md) | [Lösungen](kap25/LOESUNGEN.md) | 25.1, 25.4, 25.6 |
| 26 | Die To-do-Anwendung auf Kubernetes | [6 Aufgaben](kap26/AUFGABEN.md) | [Lösungen](kap26/LOESUNGEN.md) | 26.2, 26.3, 26.6 |
