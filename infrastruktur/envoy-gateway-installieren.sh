#!/usr/bin/env bash
# Envoy Gateway mit fester Chart-Version installieren bzw. aktualisieren (Kapitel 19.4, 24.8)
set -euo pipefail
helm upgrade --install eg oci://docker.io/envoyproxy/gateway-helm \
  --version v1.9.4 -n envoy-gateway-system --create-namespace \
  -f "$(dirname "$0")/envoy-gateway-werte.yaml"
kubectl -n envoy-gateway-system wait --for=condition=Available deployment/envoy-gateway --timeout=300s
