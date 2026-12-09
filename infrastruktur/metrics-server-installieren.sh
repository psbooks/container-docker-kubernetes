#!/usr/bin/env bash
# Metrics Server für kind (Kapitel 21.1). kind-Kubelets haben selbst signierte Zertifikate –
# deshalb --kubelet-insecure-tls. NUR für Lern- und Testcluster!
set -euo pipefail
kubectl apply -f https://github.com/kubernetes-sigs/metrics-server/releases/download/v0.9.1/components.yaml
kubectl -n kube-system patch deployment metrics-server --type json \
  -p '[{"op":"add","path":"/spec/template/spec/containers/0/args/-","value":"--kubelet-insecure-tls"}]'
kubectl -n kube-system rollout status deployment/metrics-server --timeout=300s
