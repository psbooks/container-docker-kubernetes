# Übungen zu Kapitel 17: Konfiguration und Secrets

Verweise auf Kapitel, Abschnitte und Abbildungen beziehen sich auf das Buch, Pfade auf die Wurzel des Repositorys. Im Buch stehen davon die Übungen 17.1, 17.4, 17.6. Lösungen: [`LOESUNGEN.md`](LOESUNGEN.md). (V) = Verständnis, (A) = Anwendung, (T) = Analyse und Transfer.

**Übung 17.1 (A)** – Die Begrüßung von `laufzeitinfo` aus einer ConfigMap lesen. Die ConfigMap ändern und nachweisen, dass die Anwendung den neuen Wert erst nach einem Neustart zeigt.

**Übung 17.2 (A)** – Nginx eine HTML-Datei aus einer ConfigMap ausliefern lassen. Die ConfigMap ändern und messen, wie lange es dauert, bis die neue Fassung ausgeliefert wird.

**Übung 17.3 (A)** – Ein Secret aus einer Datei anlegen, seinen Wert aus dem Cluster auslesen und dekodieren. Erklären, was das über den Schutz durch Secrets aussagt.

**Übung 17.4 (V)** – Für die folgenden Werte entscheiden, ob sie in eine ConfigMap oder in ein Secret gehören: Name der Umgebung, Passwort der Datenbank, Adresse eines Mailservers, Schlüssel für eine externe Schnittstelle, Stufe der Protokollierung, privater Schlüssel eines Zertifikats.

**Übung 17.5 (A)** – Die To-do-Anwendung auf ConfigMap und Secret umstellen und nachweisen, dass kein Manifest im Repository mehr ein Passwort enthält.

**Übung 17.6 (T)** – Einen Ablauf für den Wechsel des Datenbankpassworts der To-do-Anwendung ohne Unterbrechung beschreiben und begründen, warum die Reihenfolge wichtig ist.
