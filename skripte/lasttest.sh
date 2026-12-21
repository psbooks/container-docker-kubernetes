#!/usr/bin/env bash
# Einfacher Lasttest (Kapitel 20.7, 21.5): schickt fortlaufend Anfragen und zählt Fehler.
# Aufruf:  bash skripte/lasttest.sh <url> [dauer-sekunden] [parallele-verbindungen]
# Beispiel: bash skripte/lasttest.sh http://172.18.0.5/api/aufgaben 60 4
# Jede Anfrage öffnet eine neue Verbindung, damit sich die Last auf alle Pods verteilt (Kapitel 16.2).
set -euo pipefail
export LC_ALL=C   # Dezimalpunkt für curl-Zeiten und awk, unabhängig von der Spracheinstellung

URL="${1:?Aufruf: lasttest.sh <url> [dauer] [parallel]}"
DAUER="${2:-30}"
PARALLEL="${3:-4}"
ERGEBNIS="$(mktemp)"
trap 'rm -f "${ERGEBNIS}"' EXIT

arbeiter() {
  local ende=$(( $(date +%s) + DAUER ))
  while (( $(date +%s) < ende )); do
    # Statuscode und Antwortzeit; 000 = Verbindung fehlgeschlagen oder Zeitüberschreitung
    curl -s -o /dev/null -m 5 -w '%{http_code} %{time_total}\n' "${URL}" >> "${ERGEBNIS}" || true
  done
}

echo "Lasttest: ${URL} für ${DAUER} s mit ${PARALLEL} parallelen Verbindungen …"
for _ in $(seq "${PARALLEL}"); do arbeiter & done
wait

awk '
  { n++; zeit += $2; if ($1 != "200") { fehler++; codes[$1]++ } if ($2 > max) max = $2 }
  END {
    printf "Anfragen: %d, Fehler: %d (%.2f %%), mittlere Antwortzeit: %.0f ms, längste: %.0f ms\n",
           n, fehler, (n ? 100*fehler/n : 0), (n ? 1000*zeit/n : 0), 1000*max
    for (c in codes) printf "  Status %s: %d\n", c, codes[c]
  }' "${ERGEBNIS}"
