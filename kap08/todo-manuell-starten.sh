#!/usr/bin/env bash
# To-do-Anwendung von Hand starten (Kapitel 8.6) – sechs Schritte in fester Reihenfolge.
# Die Images sind fertig und kommen aus der Registry des Begleit-Repositorys (Kapitel 8.6).
# Andere Registry, etwa für selbst gebaute Images: TODO_REGISTRY=<registry> bash kap08/todo-manuell-starten.sh
# Aufruf:   bash kap08/todo-manuell-starten.sh
# Aufräumen: bash kap08/todo-manuell-starten.sh aufraeumen   (Volume bleibt erhalten)
set -euo pipefail
REGISTRY="${TODO_REGISTRY:-ghcr.io/psbooks}"
VERSION="${TODO_VERSION:-1.0.0}"
PASSWORT="${POSTGRES_PASSWORD:-bitte-aendern}"
VERBINDUNG="Host=db;Database=todo;Username=todo;Password=${PASSWORT}"

if [[ "${1:-}" == "aufraeumen" ]]; then
  docker rm -f frontend api db >/dev/null 2>&1 || true
  docker network rm todo-netz >/dev/null 2>&1 || true
  echo "Container und Netzwerk entfernt; Volume todo-daten bleibt (löschen: docker volume rm todo-daten)."
  exit 0
fi

# 1. Netzwerk: eigene Namensauflösung, Container finden sich über ihre Namen (8.3)
docker network create todo-netz
# 2. Volume für die Daten der Datenbank (7.4)
docker volume create todo-daten
# 3. Datenbank – ohne veröffentlichten Port, nur im Netzwerk erreichbar (7.5, 8.4)
docker run -d --name db --network todo-netz \
  -e POSTGRES_DB=todo -e POSTGRES_USER=todo -e POSTGRES_PASSWORD="${PASSWORT}" \
  -v todo-daten:/var/lib/postgresql postgres:18
until docker exec db pg_isready -h 127.0.0.1 -U todo -d todo -q; do echo "warte auf die Datenbank …"; sleep 1; done
# 4. Migration – läuft einmal und beendet sich (Vorgriff 10.5); Rückgabecode prüfen
docker run --rm --network todo-netz -e ConnectionStrings__Todo="${VERBINDUNG}" "${REGISTRY}/todo-migration:${VERSION}"
# 5. API – Name „api“, den erwartet der Reverse Proxy im Frontend (8.6)
docker run -d --name api --network todo-netz -e ConnectionStrings__Todo="${VERBINDUNG}" "${REGISTRY}/todo-api:${VERSION}"
# 6. Frontend – einziger veröffentlichter Port, nur auf dem eigenen Rechner (8.4)
docker run -d --name frontend --network todo-netz -p 127.0.0.1:8080:8080 "${REGISTRY}/todo-frontend:${VERSION}"
echo "Fertig: http://localhost:8080"
