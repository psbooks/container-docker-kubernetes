# To-do-Anwendung

Oberfläche (React, Nginx), API (ASP.NET Core) und PostgreSQL. Aufbau: Kapitel 10, Entwicklung und Betrieb mit Compose: Kapitel 11, Kubernetes-Manifeste unter `k8s/` ab Kapitel 16.

## Vorbereitung

    cp .env.example .env        # einmal; danach Passwort in .env ändern (wird nur beim allerersten Start gesetzt)
    chmod 600 .env

## Laufzeitbetrieb (Kapitel 10, 11)

Fertig gebaute Images, Oberfläche unter http://127.0.0.1:8080. Weil `compose.override.yaml` sonst automatisch dazugeladen wird, bekommen `build` und `up` immer `-f compose.yaml` (Kapitel 11.2):

    docker compose -f compose.yaml up -d --build
    docker compose ps -a

## Entwicklung (Kapitel 11.1, 11.2)

Vite-Entwicklungsserver unter http://127.0.0.1:5173, API in der Umgebung `Development`:

    docker compose up -d --build
    docker compose watch        # beenden mit Strg+C, die Anwendung läuft weiter

Zurück in den Laufzeitbetrieb: `docker compose -f compose.yaml up -d`.

## Sicherung (Kapitel 11.2)

    mkdir -p backups
    docker compose --profile backup run --rm backup

## Stoppen

    docker compose down         # Daten bleiben im Volume todo_daten
    # ACHTUNG: docker compose down -v löscht auch die Datenbank (Kapitel 9.7)
