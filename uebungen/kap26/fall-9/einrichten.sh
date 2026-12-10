#!/usr/bin/env bash
# Fall 9 – Erlaubnis api/migration → db entfernt (Kapitel 23.6).
# Imperativ, weil apply -k nichts löscht, was nur im Repository fehlt (Kapitel 24.2).
set -euo pipefail
kubectl -n todo delete networkpolicy datenbank-erlauben >/dev/null
