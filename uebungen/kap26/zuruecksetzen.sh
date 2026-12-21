#!/usr/bin/env bash
# Stellt den Stand aus dem Repository wieder her (Kapitel 26.7): Nodes freigeben, Standardablauf, Abnahme
set -euo pipefail
cd "$(dirname "$0")/../../todo/k8s"
for n in $(kubectl get nodes -o jsonpath='{range .items[?(@.spec.unschedulable==true)]}{.metadata.name}{" "}{end}'); do
  kubectl uncordon "$n" >/dev/null
done
bash ausrollen.sh >/dev/null
bash abnahme.sh
