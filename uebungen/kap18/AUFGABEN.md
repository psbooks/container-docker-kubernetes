# Übungen zu Kapitel 18: Persistente Daten in Kubernetes

Verweise auf Kapitel, Abschnitte und Abbildungen beziehen sich auf das Buch, Pfade auf die Wurzel des Repositorys. Im Buch stehen davon die Übungen 18.2, 18.6, 18.7. Lösungen: [`LOESUNGEN.md`](LOESUNGEN.md). (V) = Verständnis, (A) = Anwendung, (T) = Analyse und Transfer.

**Übung 18.1 (V)** – Anhand von Abb. 18.2 erklären, was zwischen dem Anlegen eines PVC mit der Standard-StorageClass von kind und dem laufenden Pod geschieht.

**Übung 18.2 (A)** – Einen PVC anlegen, in einen Pod einbinden, Daten schreiben, den Pod ersetzen und prüfen, ob die Daten noch da sind.

**Übung 18.3 (A)** – Die Datenbank der To-do-Anwendung auf ein StatefulSet umstellen und nachweisen, dass Aufgaben das Löschen von `db-0` überstehen.

**Übung 18.4 (A)** – Die Migration für Version 1.1.0 der To-do-Anwendung als versionierten Job mit Wartelogik ausführen und danach die API auf 1.1.0 aktualisieren.

**Übung 18.5 (T)** – Das Ergebnis des Experiments aus Abschnitt 18.7 erklären und beschreiben, was in einem Cluster mit Netzwerkspeicher anders wäre.

**Übung 18.6 (A)** – Den Backup-CronJob von Hand auslösen, die Sicherung auf den eigenen Rechner kopieren und nach einem simulierten Datenverlust wiederherstellen.

**Übung 18.7 (T)** – Ein Team schlägt vor, PostgreSQL für mehr Ausfallsicherheit mit drei Replikas im StatefulSet zu betreiben. Den Vorschlag bewerten.
