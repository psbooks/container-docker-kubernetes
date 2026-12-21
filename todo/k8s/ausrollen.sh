#!/usr/bin/env bash
# Standardablauf zum Ausrollen der To-do-Anwendung (Kapitel 24.3, 25.5, 26.3)
# Aufruf: bash ausrollen.sh [overlay]      Standard-Overlay: lernen
set -euo pipefail
cd "$(dirname "$0")"
OVERLAY="overlays/${1:-lernen}"

echo "== 1. Rendern und prüfen =="
kubectl kustomize "${OVERLAY}" > /dev/null
JOB="$(kubectl kustomize "${OVERLAY}" | awk '/^kind: Job$/{f=1} f && /^  name: /{print $2; exit}')"
echo "Migrations-Job dieses Stands: ${JOB}"

echo "== 2. Alten Migrations-Job entfernen =="
# Jobs sind unveränderlich. Ändert sich die Konfiguration (neuer Name durch den Generator),
# ändert sich auch die Job-Vorlage – apply würde scheitern (Kapitel 24.3, getestet).
# Die Migration ist idempotent; ein erneuter Lauf schadet nicht.
kubectl -n todo delete job -l app.kubernetes.io/component=migration --ignore-not-found --wait=true

echo "== 3. Unterschiede anzeigen =="
kubectl diff -k "${OVERLAY}" || true   # Rückgabe 1 bedeutet: es gibt Unterschiede

# Zwei Stufen (Kapitel 24.3, getestet): Erst alles außer API und Frontend – darunter Konfiguration,
# Datenbank und Migrations-Job. Scheitert die Migration, bleibt die laufende API-Version unangetastet.
# Ein einziges apply würde die API gleichzeitig mit der Migration ausrollen (Befund 26.7, Fall 5).
STUFE1='app.kubernetes.io/component notin (api,frontend)'

echo "== 4. Stufe 1 anwenden: Konfiguration, Datenbank, Migration =="
kubectl apply -k "${OVERLAY}" -l "${STUFE1}"

echo "== 5. Auf Datenbank und Migration warten =="
kubectl -n todo rollout status statefulset/db --timeout=300s
# kubectl wait auf „complete“ würde bei einem gescheiterten Job bis zum Zeitlimit warten
# (Kapitel 18.6), und mehrere --for wirken nicht als Entweder-oder (getestet).
# Deshalb fragt die Schleife beide Bedingungen ab.
ERGEBNIS=""
for _ in $(seq 300); do
  ZUSTAND="$(kubectl -n todo get job "${JOB}" -o jsonpath='{range .status.conditions[*]}{.type}={.status} {end}')"
  case "${ZUSTAND}" in
    *Complete=True*) ERGEBNIS=erfolgreich; break ;;
    *Failed=True*)   ERGEBNIS=gescheitert; break ;;
  esac
  sleep 1
done
if [[ "${ERGEBNIS}" != erfolgreich ]]; then
  echo "Migration nicht erfolgreich (${ERGEBNIS:-Zeitlimit}) – API und Frontend werden NICHT aktualisiert."
  echo "Diagnose: kubectl -n todo logs job/${JOB}"
  exit 1
fi
echo "Migration ${JOB} erfolgreich."

echo "== 6. Stufe 2 anwenden: alles (neu dazu: API, Frontend, Autoscaler) =="
kubectl apply -k "${OVERLAY}"

echo "== 7. Auf Rollouts warten =="
kubectl -n todo rollout status deployment/api --timeout=300s
kubectl -n todo rollout status deployment/frontend --timeout=300s
echo "Fertig."
