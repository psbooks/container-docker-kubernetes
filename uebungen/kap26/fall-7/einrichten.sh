#!/usr/bin/env bash
# Fall 7 – „Wartung“: Node der Datenbank sperren und den Datenbank-Pod löschen (Kapitel 18.7)
set -euo pipefail
NODE="$(kubectl -n todo get pod db-0 -o jsonpath='{.spec.nodeName}')"
kubectl cordon "$NODE" >/dev/null
kubectl -n todo delete pod db-0 --wait=false >/dev/null
