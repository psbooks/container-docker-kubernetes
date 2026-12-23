# Übungen zu Kapitel 9: Mehrere Container mit Docker Compose betreiben

Verweise auf Kapitel, Abschnitte und Abbildungen beziehen sich auf das Buch, Pfade auf die Wurzel des Repositorys. Im Buch stehen davon die Übungen 9.2, 9.4, 9.6. Lösungen: [`LOESUNGEN.md`](LOESUNGEN.md). (V) = Verständnis, (A) = Anwendung, (T) = Analyse und Transfer.

**Übung 9.1 (V)** – Drei Vorteile einer Compose-Datei gegenüber einem Startskript nennen und zwei Dinge, die Compose nicht leistet.

**Übung 9.2 (A)** – Die folgende Datei enthält vier Fehler: einen Tabulator, eine falsche Einrückung, einen Port ohne Anführungszeichen und einen einzelnen Text, wo eine Zuordnung erwartet wird. Die Datei liegt auch unter `uebungen/kap09/uebung-9-2/`. Die Fehler finden, korrigieren und mit `docker compose config` prüfen.

```yaml
services:
  web:
    image: nginx:1.30-alpine
    ports:
    - 127.0.0.1:8080:80
	environment: TZ=Europe/Berlin
  depends_on:
      - db
  db:
    image: postgres:18
```

**Übung 9.3 (A)** – Ein Startskript startet einen Nginx-Container mit veröffentlichtem Port und einen PostgreSQL-Container mit Volume in einem eigenen Netzwerk. Es in eine `compose.yaml` übersetzen und die Entsprechungen benennen.

**Übung 9.4 (A)** – Für das To-do-Projekt nacheinander `stop`, `down` und `down -v` ausführen und nach jedem Schritt festhalten, welche Container, Netzwerke und Volumes noch existieren und ob die Aufgaben erhalten sind.

**Übung 9.5 (A)** – Das Datenbankpasswort als Pflichtvariable formulieren und mit `docker compose config` zeigen, was ohne und mit `.env` passiert.

**Übung 9.6 (T)** – Ein Kollege berichtet: „Beim ersten Start mit leerer Datenbank startet die API nicht. Nach einem zweiten `up` geht es.“ Die Ursache erklären und die Lösung beschreiben.

**Übung 9.7 (T)** – Bewerten, ob Compose für die folgenden drei Fälle geeignet ist: eine Entwicklungsumgebung für ein Team, die Website eines Vereins auf einem gemieteten Server, ein Online-Shop mit Lastspitzen, der nicht ausfallen darf.
