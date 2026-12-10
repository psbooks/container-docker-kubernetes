#!/usr/bin/env bash
# Fall 6 – API hängt: Fehlersimulation einschalten, dann einen API-Pod „hängen“ lassen (Kapitel 20.2)
set -euo pipefail
cd "$(dirname "$0")"
kubectl -n todo delete job -l app.kubernetes.io/component=migration --ignore-not-found >/dev/null
kubectl apply -k . >/dev/null
kubectl -n todo rollout status deployment/api --timeout=300s >/dev/null
POD="$(kubectl -n todo get pods -l app.kubernetes.io/name=todo-api -o jsonpath='{.items[0].metadata.name}')"
# Ohne curl im Image: Anfrage über eine kurzlebige Weiterleitung auf genau diesen Pod
kubectl -n todo port-forward "pod/${POD}" 18080:8080 >/dev/null 2>&1 & PF=$!
sleep 2; curl -s -X POST http://127.0.0.1:18080/api/simulation/haengen >/dev/null; kill "$PF"
