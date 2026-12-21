#!/usr/bin/env bash
# Selbst signiertes Zertifikat für todo.lernen.test erzeugen und als TLS-Secret anlegen (Kapitel 19.6).
# Der private Schlüssel ist ein Geheimnis: Er wird nur in ein temporäres Verzeichnis geschrieben.
set -euo pipefail
TMP="$(mktemp -d)"; trap 'rm -rf "$TMP"' EXIT
openssl req -x509 -newkey rsa:2048 -nodes -days 30 \
  -subj "/CN=todo.lernen.test" -addext "subjectAltName=DNS:todo.lernen.test" \
  -keyout "$TMP/tls.key" -out "$TMP/tls.crt"
kubectl -n infrastruktur create secret tls todo-tls --cert="$TMP/tls.crt" --key="$TMP/tls.key" \
  --dry-run=client -o yaml | kubectl apply -f -
