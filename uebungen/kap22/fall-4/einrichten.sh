#!/usr/bin/env bash
# Fall 4 – „Wartungsarbeiten“: Node mit der Datenbank wird gesperrt und geleert (Lösung: Anhang F, Übung 22.4)
set -euo pipefail
NODE="$(kubectl -n todo get pod db-0 -o jsonpath='{.spec.nodeName}')"
kubectl drain "${NODE}" --ignore-daemonsets --delete-emptydir-data --timeout=180s >/dev/null
echo "Wartungsarbeiten abgeschlossen."
