# Übungen zu Kapitel 7: Daten in Containern speichern

Verweise auf Kapitel, Abschnitte und Abbildungen beziehen sich auf das Buch, Pfade auf die Wurzel des Repositorys. Im Buch stehen davon die Übungen 7.2, 7.4, 7.6. Lösungen: [`LOESUNGEN.md`](LOESUNGEN.md). (V) = Verständnis, (A) = Anwendung, (T) = Analyse und Transfer.

**Übung 7.1 (V)** – An einem Beispiel erklären, warum eine Datei nach `docker stop` und `docker start` noch vorhanden ist, nach `docker rm` und einem neuen `docker run` aber nicht.

**Übung 7.2 (A)** – Nachweisen, dass die Daten einer PostgreSQL-Datenbank das Ersetzen des Containers überleben. Die Befehle mit Prüfschritten festhalten.

**Übung 7.3 (V)** – Named Volume und Bind Mount anhand von Lebenszyklus, Speicherort, Verhalten am Zielpfad und Rechten vergleichen.

**Übung 7.4 (T)** – Für eine Webanwendung mit Benutzerkonten, hochgeladenen Profilbildern, einer Konfigurationsdatei, temporären Exportdateien und Logs jeweils den passenden Speicherort wählen und die Wahl begründen.

**Übung 7.5 (T)** – Ein Kollege ändert das Datenbankpasswort in der Startkonfiguration seines PostgreSQL-Containers. Danach kann sich niemand mehr anmelden. Die Ursache erklären und zwei Wege zur Lösung nennen.

**Übung 7.6 (A)** – Die Tabelle `notizen` sichern, das Volume löschen und die Daten aus der Sicherung wiederherstellen. Jeden Schritt mit einer Abfrage prüfen.

**Übung 7.7 (T)** – Ein Konzept für die Sicherung der Mitgliederdatenbank eines kleinen Vereins entwerfen. Es soll Häufigkeit, Aufbewahrung, Speicherort und Wiederherstellungstest festlegen.
