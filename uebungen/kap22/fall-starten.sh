#!/usr/bin/env bash
# Startet einen Fall des Fehler-Parcours (Kapitel 22)
set -euo pipefail
cd "$(dirname "$0")"
FALL="fall-${1:?Aufruf: fall-starten.sh <1-6>}"
if [[ -x "${FALL}/einrichten.sh" || -f "${FALL}/einrichten.sh" ]]; then bash "${FALL}/einrichten.sh"
else
  # Jobs sind unveränderlich; ändert ein Fall die Konfiguration, braucht der Migrations-Job eine neue Vorlage
  kubectl -n todo delete job -l app.kubernetes.io/component=migration --ignore-not-found >/dev/null
  kubectl apply -k "${FALL}" >/dev/null
fi
echo "${FALL} ist aktiv. Viel Erfolg bei der Diagnose!"
