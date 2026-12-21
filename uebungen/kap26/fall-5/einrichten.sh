#!/usr/bin/env bash
# Fall 5 über den Standardablauf (Kapitel 24.3): Die Migration scheitert in Stufe 1,
# das Skript bricht ab, die laufende API bleibt unberührt (Kapitel 26.7).
cd "$(dirname "$0")/../../../todo/k8s"
echo "Fall 5 läuft über den Standardablauf und wartet, bis die Migration scheitert (rund zwei Minuten) …"
bash ausrollen.sh ../../../uebungen/kap26/fall-5 >/dev/null 2>&1 || true
