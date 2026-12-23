# Übungen zu Kapitel 8: Container über Netzwerke verbinden

Verweise auf Kapitel, Abschnitte und Abbildungen beziehen sich auf das Buch, Pfade auf die Wurzel des Repositorys. Im Buch stehen davon die Übungen 8.2, 8.4, 8.5. Lösungen: [`LOESUNGEN.md`](LOESUNGEN.md). (V) = Verständnis, (A) = Anwendung, (T) = Analyse und Transfer.

**Übung 8.1 (A)** – Einen `psql`-Client in einem eigenen Container über ein eigenes Netzwerk mit einer PostgreSQL-Datenbank verbinden, ohne einen Port zu veröffentlichen.

**Übung 8.2 (V)** – Erklären, warum eine Anwendung im Container mit der Verbindungszeichenfolge `Host=localhost` ihre Datenbank nicht findet, obwohl genau diese Einstellung auf dem Entwicklungsrechner funktioniert hat.

**Übung 8.3 (T)** – Die folgenden drei Konfigurationen einer Webanwendung mit Datenbank hinsichtlich Funktion und Sicherheit bewerten:

1. Webanwendung mit `-p 8080:8080`, Datenbank mit `-p 5432:5432`.
2. Webanwendung mit `-p 127.0.0.1:8080:8080`, Datenbank ohne veröffentlichten Port.
3. Webanwendung mit `-p 127.0.0.1:8080:8080`, Datenbank mit `-p 127.0.0.1:15432:5432`, und die Webanwendung verbindet sich mit `db:15432`.

**Übung 8.4 (T)** – Die folgenden Meldungen den Stufen der Diagnosetreppe zuordnen und jeweils den nächsten Prüfschritt nennen:

1. `could not translate host name "datenbank" to address`
2. `connection to server at "db" (172.19.0.2), port 5432 failed: Connection refused`
3. Der Verbindungsversuch hängt und bricht nach 30 Sekunden ab.
4. `FATAL: password authentication failed for user "todo"`

**Übung 8.5 (A)** – Die To-do-Anwendung nach Abschnitt 8.6 von Hand starten, einige Aufgaben anlegen und anschließend vollständig aufräumen, ohne das Volume zu löschen. Nachweisen, dass die Aufgaben nach einem erneuten Start noch vorhanden sind.
