#!/usr/bin/env bash
# Schwachstellen-Scan eines lokalen Images mit Grype (Kapitel 23.2)
# Aufruf: bash skripte/scannen.sh <image:tag> [weitere Grype-Optionen]
# Beispiel: bash skripte/scannen.sh todo-api:1.2.0 --only-fixed
# Der Scanner läuft selbst als Container – fest auf Version und Digest (Kapitel 25.7).
# Das Image wird als Archiv übergeben; der Docker-Socket wird NICHT eingebunden (Kapitel 3.4, 23.2).
set -euo pipefail
IMAGE="${1:?Aufruf: scannen.sh <image:tag> [optionen]}"; shift
GRYPE="anchore/grype:v0.121.1@sha256:6b06708b036f74b2cd70e94b706b4586af96d1932e6ac46255940b2e39dd44a9"
TMP="$(mktemp -d)"; trap 'rm -rf "${TMP}"' EXIT
docker save "${IMAGE}" -o "${TMP}/image.tar"
# Die Schwachstellendatenbank liegt im Volume grype-db und wird bei jedem Lauf aktualisiert
docker run --rm -v grype-db:/.cache/grype -v "${TMP}:/scan:ro" "${GRYPE}" \
  docker-archive:/scan/image.tar "$@"
