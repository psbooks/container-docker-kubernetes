#!/usr/bin/env bash
# Spielt eine Sicherung in die laufende Datenbank ein (Kapitel 26.9).
# ACHTUNG: Datenverlust! Ersetzt alle Daten der Anwendung durch den Stand der Sicherung.
# Aufruf: bash wiederherstellen.sh <dump-datei>
set -euo pipefail
DUMP="${1:?Aufruf: wiederherstellen.sh <dump-datei>}"
# Während der Wiederherstellung keine Schreibzugriffe: API anhalten (der Autoscaler bleibt außen vor)
kubectl -n todo scale deployment/api --replicas=0 >/dev/null
# Der Klartext-Dump legt Tabellen selbst an – vorhandene vorher entfernen (getestet in 18.8)
kubectl -n todo exec db-0 -- sh -c \
  'psql -v ON_ERROR_STOP=1 -q -U "$POSTGRES_USER" -d "$POSTGRES_DB" -c "SET client_min_messages = warning; DROP TABLE IF EXISTS \"Aufgaben\", \"__EFMigrationsHistory\";"'
kubectl -n todo exec -i db-0 -- sh -c 'psql -v ON_ERROR_STOP=1 -q -U "$POSTGRES_USER" -d "$POSTGRES_DB"' < "$DUMP" >/dev/null
kubectl -n todo scale deployment/api --replicas=2 >/dev/null
kubectl -n todo rollout status deployment/api --timeout=300s >/dev/null
echo "Wiederhergestellt aus ${DUMP}."
