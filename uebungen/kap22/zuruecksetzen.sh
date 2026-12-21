#!/usr/bin/env bash
# Stellt den funktionierenden Stand wieder her (Kapitel 22): Nodes freigeben, Manifeste anwenden, warten
set -euo pipefail
cd "$(dirname "$0")/../../todo/k8s"
for n in $(kubectl get nodes -o jsonpath='{range .items[?(@.spec.unschedulable==true)]}{.metadata.name}{" "}{end}'); do
  kubectl uncordon "$n" >/dev/null
done
kubectl apply -f . >/dev/null
kubectl -n todo rollout status statefulset/db --timeout=300s >/dev/null
kubectl -n todo rollout status deployment/api --timeout=300s >/dev/null
kubectl -n todo rollout status deployment/frontend --timeout=300s >/dev/null
echo "Funktionierender Stand wiederhergestellt."
