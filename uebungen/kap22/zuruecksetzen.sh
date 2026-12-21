#!/usr/bin/env bash
# Stellt den funktionierenden Stand wieder her (Kapitel 22)
set -euo pipefail
for n in $(kubectl get nodes -o jsonpath='{range .items[?(@.spec.unschedulable==true)]}{.metadata.name}{" "}{end}'); do
  kubectl uncordon "$n"
done
bash "$(dirname "$0")/../../todo/k8s/ausrollen.sh" >/dev/null
echo "Funktionierender Stand wiederhergestellt."
