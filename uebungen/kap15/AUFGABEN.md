# Übungen zu Kapitel 15: Deployments, ReplicaSets und Jobs

Verweise auf Kapitel, Abschnitte und Abbildungen beziehen sich auf das Buch, Pfade auf die Wurzel des Repositorys. Im Buch stehen davon die Übungen 15.1, 15.3, 15.6. Lösungen: [`LOESUNGEN.md`](LOESUNGEN.md). (V) = Verständnis, (A) = Anwendung, (T) = Analyse und Transfer.

**Übung 15.1 (A)** – Das Deployment für `laufzeitinfo` mit drei Replikas anlegen, einen Pod löschen und beobachten, was passiert. Danach einem Pod das Label ändern und das Verhalten erklären.

**Übung 15.2 (A)** – Ein Update von Version 1.0.0 auf 1.1.0 durchführen und dabei die ReplicaSets beobachten. Das Update einmal mit `maxSurge: 0` und `maxUnavailable: 1` wiederholen und den Ablauf vergleichen.

**Übung 15.3 (A)** – Ein Update auf einen Tag durchführen, den es nicht gibt. Nachweisen, dass die alten Pods weiterlaufen, mit `rollout undo` zurückkehren und den Stand von Datei und Cluster wieder angleichen.

**Übung 15.4 (A)** – Das Deployment auf fünf Replikas skalieren und einen Worker-Node leeren. Die Verteilung der Pods vor und nach dem Leeren festhalten und den Node wieder freigeben.

**Übung 15.5 (A)** – `laufzeitinfo` als Job einmal erfolgreich und einmal mit `--fehler` ausführen. Status, Anzahl der Versuche und Ereignisse beider Jobs vergleichen.

**Übung 15.6 (T)** – Für die folgenden Aufgaben den passenden Typ von Workload wählen und die Wahl begründen: ein Webshop, eine nächtliche Bereinigung alter Daten, ein Programm, das auf jedem Node Logs einsammelt, eine Datenbank mit einer Instanz und ein einmaliger Import von Daten.
