# Übungen zu Kapitel 11: Compose für Entwicklung und Betrieb

Verweise auf Kapitel, Abschnitte und Abbildungen beziehen sich auf das Buch, Pfade auf die Wurzel des Repositorys. Im Buch stehen davon die Übungen 11.4, 11.5, 11.6. Lösungen: [`LOESUNGEN.md`](LOESUNGEN.md). (V) = Verständnis, (A) = Anwendung, (T) = Analyse und Transfer.

**Übung 11.1 (A)** – Den Entwicklungsmodus einrichten, einen Text in der Oberfläche und einen Endpunkt der API ändern und festhalten, wie und wie schnell jede Änderung ankommt.

**Übung 11.2 (V)** – Die Ausgabe von `docker compose config` mit und ohne Override-Datei vergleichen und jeden Unterschied erklären.

**Übung 11.3 (A)** – Mit dem Profil `backup` eine Sicherung anlegen und sie in eine leere Datenbank einspielen.

**Übung 11.4 (T)** – Einen Ausfall der Datenbank während des Betriebs simulieren. Erklären, welche der Mechanismen Bedingung, Neustartrichtlinie und Wiederholungslogik dabei jeweils greifen und welche nicht.

**Übung 11.5 (A)** – Ein Update von Version 1.0.0 auf 1.1.0 und den Rückweg durchführen, ohne Daten zu verlieren. Festhalten, was nach dem Rückweg mit dem Datenbankschema ist.

**Übung 11.6 (T)** – Die folgende Compose-Datei enthält sechs Sicherheitsmängel. Sie finden und die Korrekturen nach ihrem Risiko ordnen. Die Datei liegt auch unter `uebungen/kap11/uebung-11-6/`.

```yaml
services:
  db:
    image: postgres:latest
    ports:
      - "5432:5432"
    environment:
      POSTGRES_PASSWORD: Sommer2026
  web:
    image: meine-firma/shop:latest
    user: root
    ports:
      - "80:8080"
```

**Übung 11.7 (T)** – Ein Betrieb möchte die To-do-Anwendung für 200 Mitarbeitende betreiben, und sie soll auch bei Ausfall eines Servers verfügbar bleiben. Begründen, ob Compose dafür ausreicht.
