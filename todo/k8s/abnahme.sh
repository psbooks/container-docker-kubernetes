#!/usr/bin/env bash
# Abnahmeskript der To-do-Anwendung (Kapitel 26.3): prüft den laufenden Stand von außen und innen.
# Aufruf:  bash abnahme.sh [overlay]          Standard-Overlay: lernen
# Ohne direkt erreichbare Gateway-Adresse (WSL 2, macOS): ADRESSE=127.0.0.1:8443 bash abnahme.sh
#   (vorher: kubectl -n envoy-gateway-system port-forward service/<envoy-service> 8443:443)
# Rückgabe: Anzahl der nicht bestandenen Prüfungen (0 = alles bestanden)
set -uo pipefail
cd "$(dirname "$0")"
OVERLAY="overlays/${1:-lernen}"
NS=todo
HOST=todo.lernen.test
FEHLER=0

pruefe() {   # pruefe "<Beschreibung>" <Befehl …>
  local text="$1"; shift
  if "$@" >/dev/null 2>&1; then printf '  bestanden        %s\n' "$text"
  else printf '  NICHT BESTANDEN  %s\n' "$text"; FEHLER=$((FEHLER + 1)); fi
}

echo "== Cluster =="
# Alle Pods außer abgeschlossenen Jobs und auslaufenden Pods (nach einem Rollout) müssen bereit sein
pods_bereit() {
  local nicht_bereit
  nicht_bereit="$(kubectl -n "$NS" get pods --no-headers \
    -o custom-columns=NAME:.metadata.name,PHASE:.status.phase,BEREIT:.status.containerStatuses[*].ready,ENDE:.metadata.deletionTimestamp \
    | awk '$2 != "Succeeded" && $4 == "<none>" && $3 ~ /false|<none>/')"
  [[ -z "$nicht_bereit" ]] || { echo "$nicht_bereit" >&2; return 1; }
}
pruefe "Alle Pods im Namespace ${NS} bereit" pods_bereit

endpunkte() {   # mindestens ein bereiter Endpunkt hinter dem Service
  [[ -n "$(kubectl -n "$NS" get endpointslices -l "kubernetes.io/service-name=$1" \
    -o jsonpath='{.items[*].endpoints[?(@.conditions.ready==true)].addresses[0]}')" ]]
}
for svc in db api frontend; do pruefe "Service ${svc} hat bereite Endpunkte" endpunkte "$svc"; done

job_fertig() {
  local job
  job="$(kubectl kustomize "$OVERLAY" | awk '/^kind: Job$/{f=1} f && /^  name: /{print $2; exit}')"
  local status
  status="$(kubectl -n "$NS" get job "$job" -o jsonpath='{.status.succeeded}' 2>&1)"
  [[ "$status" == "1" ]] && return 0
  # Einen Tag nach seinem Ende räumt Kubernetes den Job ab (ttlSecondsAfterFinished, Kapitel 18.6).
  # Dann bezeugt die Bereitschaft der API das Schema, denn ihre Prüfabfrage liest alle Spalten (Kapitel 20.3).
  [[ "$status" == *NotFound* ]]
}
pruefe "Migrations-Job dieses Stands erfolgreich" job_fertig

route_ok() {
  local status
  status="$(kubectl -n "$NS" get httproute todo \
    -o jsonpath='{range .status.parents[*].conditions[*]}{.type}={.status} {end}')"
  [[ "$status" == *"Accepted=True"* && "$status" == *"ResolvedRefs=True"* ]]
}
pruefe "HTTPRoute todo angenommen, Verweise aufgelöst" route_ok

echo "== Von außen über das Gateway =="
ADRESSE="${ADRESSE:-$(kubectl -n infrastruktur get gateway haupt -o jsonpath='{.status.addresses[0].value}')}"
IP="${ADRESSE%%:*}"; PORT="443"; [[ "$ADRESSE" == *:* ]] && PORT="${ADRESSE##*:}"
echo "  Adresse: ${IP}:${PORT} (Host ${HOST})"
# -k: selbst signiertes Zertifikat aus Kapitel 19.6
https() { curl -sk -m 10 --resolve "${HOST}:${PORT}:${IP}" "$@"; }
URL="https://${HOST}:${PORT}"

pruefe "HTTPS: Oberfläche liefert 200" \
  test "$(https -o /dev/null -w '%{http_code}' "$URL/")" = 200

# Erwartete Version: Tag des API-Images. Bei Images per Digest (Kapitel 25.5) gibt es keinen Tag,
# dann gilt das Suffix des Migrations-Jobs (migration-1-2-0 → 1.2.0). Vorgabe von außen: ERWARTET=<version>
if [[ -z "${ERWARTET:-}" ]]; then
  ERWARTET="$(kubectl kustomize "$OVERLAY" | awk '/image: .*todo-api:/{sub(/.*todo-api:/,""); print; exit}')"
fi
if [[ -z "$ERWARTET" ]]; then
  ERWARTET="$(kubectl kustomize "$OVERLAY" | awk '/^kind: Job$/{f=1} f && /^  name: migration-/{sub(/^  name: migration-/,""); gsub(/-/,"."); print; exit}')"
fi
version_ok() { [[ "$(https "$URL/api/info")" == *"\"version\":\"${ERWARTET}\""* ]]; }
pruefe "Info-Endpunkt meldet Version ${ERWARTET:-?}" version_ok

crud() {
  local id
  id="$(https -X POST -H 'Content-Type: application/json' -d '{"titel":"Abnahme"}' "$URL/api/aufgaben" \
        | sed -n 's/.*"id":\([0-9]*\).*/\1/p')"
  [[ -n "$id" ]] || return 1
  https "$URL/api/aufgaben" | grep -q "\"id\":${id}," || return 1
  https -X PUT -H 'Content-Type: application/json' -d '{"erledigt":true}' "$URL/api/aufgaben/${id}/erledigt" \
    | grep -q '"erledigt":true' || return 1
  test "$(https -o /dev/null -w '%{http_code}' -X DELETE "$URL/api/aufgaben/${id}")" = 204
}
pruefe "CRUD: anlegen, lesen, abhaken, löschen" crud

echo
if (( FEHLER == 0 )); then echo "Abnahme bestanden."; else echo "Abnahme NICHT bestanden: ${FEHLER} Prüfung(en)."; fi
exit "$FEHLER"
