# Lösungen zu Kapitel 8: Container über Netzwerke verbinden

Aufgaben: [`AUFGABEN.md`](AUFGABEN.md).

**Übung 8.1** – Gemeinsames Netzwerk, Verbindung über den Containernamen:

```bash
docker network create lernnetz
docker run -d --name db --network lernnetz -e POSTGRES_PASSWORD=geheim postgres:18
until docker exec db pg_isready -h 127.0.0.1 -U postgres -q; do sleep 1; done
docker run --rm -it --network lernnetz -e PGPASSWORD=geheim postgres:18 psql -h db -U postgres -c 'SELECT 1;'
docker rm -f -v db
docker network rm lernnetz
```

Kein `-p` ist nötig, denn beide Container sind im selben Netzwerk und erreichen sich über den Namen `db` und den Containerport 5432. Die Datenbank läuft hier ohne eigenes Volume, `-v` entfernt deshalb das anonyme Volume mit.

**Übung 8.2** – `localhost` bezeichnet immer den eigenen Netzwerk-Namensraum. Auf dem Entwicklungsrechner liefen Anwendung und Datenbank auf demselben Rechner. Im Container ist `localhost` der Container selbst, und dort läuft keine Datenbank. Die Datenbank ist ein anderer Container und wird über ihren Namen im gemeinsamen Netzwerk angesprochen.

**Übung 8.3** – Bewertung:

1. Funktioniert, ist aber unsicher. Die Datenbank ist auf allen Schnittstellen des Hosts veröffentlicht und damit aus dem ganzen Netz erreichbar. Auch die Webanwendung ist für alle erreichbar, was gewollt sein kann.
2. Funktioniert und ist die sicherste Variante. Nur die Webanwendung ist erreichbar, und zwar nur lokal. Die Datenbank erreicht nur, wer im selben Netzwerk ist.
3. Funktioniert nicht. Die Webanwendung verbindet sich über das Netzwerk der Container mit `db`, und dort gilt der Containerport 5432. Der Hostport 15432 existiert nur auf dem Host. Der veröffentlichte Port der Datenbank ist zudem für den Betrieb unnötig, für eine Diagnose vom Host aus aber vertretbar.

**Übung 8.4** – Zuordnung zur Diagnosetreppe:

1. Stufe 3, der Name wird nicht aufgelöst. Nächster Schritt: Sind beide Container im selben Netzwerk, und stimmt der Name? Prüfen mit `docker network inspect`.
2. Stufe 4 oder 5. Der Name wird aufgelöst, aber auf dem Port lauscht niemand. Läuft die Datenbank schon? Logs des Ziels lesen.
3. Stufe 2 oder 4. Ein Verbindungsversuch, der ins Leere läuft, deutet auf ein Ziel, das nicht erreichbar ist, etwa ein anderes Netzwerk oder eine falsche Adresse. Netzwerke beider Container prüfen.
4. Stufe 6. Das Netzwerk funktioniert, die Datenbank antwortet und lehnt die Anmeldung ab. Zugangsdaten prüfen, auch die Frage aus Übung 7.5.

**Übung 8.5** – Mit dem Skript `kap08/todo-manuell-starten.sh` starten, Aufgaben im Browser anlegen, dann alle Container und das Netzwerk entfernen, ohne `docker volume rm`. Nach erneutem Start des Skripts sind die Aufgaben noch da, weil sie im Volume liegen. Ein typischer Fehler ist ein `docker volume prune --all` beim Aufräumen, das auch das benannte Volume `todo-daten` löscht, solange kein Container es eingebunden hat.
