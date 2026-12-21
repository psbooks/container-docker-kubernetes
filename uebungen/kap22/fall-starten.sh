#!/usr/bin/env bash
# Startet einen Fall des Fehler-Parcours (Kapitel 22)
set -euo pipefail
cd "$(dirname "$0")"
FALL="fall-${1:?Aufruf: fall-starten.sh <1-6>}"
if [[ -f "${FALL}/einrichten.sh" ]]; then bash "${FALL}/einrichten.sh"
else kubectl apply -f "${FALL}/" >/dev/null
fi
echo "${FALL} ist aktiv. Viel Erfolg bei der Diagnose!"
