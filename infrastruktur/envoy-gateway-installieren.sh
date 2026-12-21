#!/usr/bin/env bash
# Envoy Gateway mit fester Chart-Version installieren bzw. aktualisieren (Kapitel 19.4, 24.8)
set -euo pipefail
VERSION=v1.10.0
# Helm aktualisiert keine Ressourcendefinitionen (CRDs) eines bestehenden Releases.
# Deshalb werden sie vorher eingespielt, wie es die offizielle Anleitung verlangt (24.8).
helm show crds oci://docker.io/envoyproxy/gateway-helm --version "$VERSION" \
  | kubectl apply --server-side --force-conflicts -f -
helm upgrade --install eg oci://docker.io/envoyproxy/gateway-helm \
  --version "$VERSION" -n envoy-gateway-system --create-namespace \
  -f "$(dirname "$0")/envoy-gateway-werte.yaml"
kubectl -n envoy-gateway-system wait --for=condition=Available deployment/envoy-gateway --timeout=300s
