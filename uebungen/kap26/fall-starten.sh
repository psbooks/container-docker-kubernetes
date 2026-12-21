#!/usr/bin/env bash
# Startet einen Fehlerfall der Generalprobe (Kapitel 26.7)
# Aufruf: bash uebungen/kap26/fall-starten.sh <1-9>
set -euo pipefail
cd "$(dirname "$0")"
FALL="fall-${1:?Aufruf: fall-starten.sh <1-9>}"
if [[ -f "${FALL}/einrichten.sh" ]]; then bash "${FALL}/einrichten.sh"
else
  # Jobs sind unveränderlich; Fälle mit geänderter Konfiguration brauchen eine neue Vorlage (Kapitel 24.3)
  kubectl -n todo delete job -l app.kubernetes.io/component=migration --ignore-not-found >/dev/null
  kubectl apply -k "${FALL}" >/dev/null
fi
echo "${FALL} ist aktiv. Bearbeitung mit dem Diagnoseprotokoll, danach Abnahmeskript."
