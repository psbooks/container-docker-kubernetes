# Übungen zu Kapitel 10: Die To-do-Anwendung mit Compose betreiben

Verweise auf Kapitel, Abschnitte und Abbildungen beziehen sich auf das Buch, Pfade auf die Wurzel des Repositorys. Im Buch stehen davon die Übungen 10.4, 10.5, 10.6. Lösungen: [`LOESUNGEN.md`](LOESUNGEN.md). (V) = Verständnis, (A) = Anwendung, (T) = Analyse und Transfer.

**Übung 10.1 (V)** – Den Weg einer Anfrage „Aufgabe abhaken“ vom Browser bis zur Datenbank aufzeichnen, mit allen Namen und Ports.

**Übung 10.2 (V)** – Jede Zeile der `compose.yaml` aus Abschnitt 10.7 erklären und dem Kapitel zuordnen, in dem das zugrunde liegende Konzept eingeführt wurde.

**Übung 10.3 (T)** – Die vier Wege, das Schema in die Datenbank zu bringen (Abschnitt 10.5), für den Fall bewerten, dass die API später mit drei Instanzen gleichzeitig läuft.

**Übung 10.4 (A)** – Im Verzeichnis `uebungen/kap10/aufgabe-10-4/` liegt ein Stand der To-do-Anwendung mit drei Fehlern. Die Anwendung zum Laufen bringen und für jeden Fehler Symptom, entscheidende Logzeile und Korrektur festhalten.

**Übung 10.5 (A)** – Die Versuche aus Abschnitt 10.9 durchführen und vor dem letzten eine Sicherung mit `docker compose exec` anlegen. Nach dem Versuch die Daten aus der Sicherung wiederherstellen.

**Übung 10.6 (A)** – Den Quellstand der Version 1.1.0 einspielen, die ein Feld „Fälligkeitsdatum“ ergänzt (`zwischenstaende/todo-1.1.0`). Die Images neu bauen, die Migration laufen lassen und prüfen, dass die vorhandenen Aufgaben erhalten bleiben und neue ein Fälligkeitsdatum bekommen können.
