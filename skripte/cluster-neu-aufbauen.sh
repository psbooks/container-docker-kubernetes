#!/usr/bin/env bash
# Test auf der grünen Wiese (Kapitel 26.5): Cluster löschen und alles nur aus dem Repository neu aufbauen.
# ACHTUNG: Datenverlust! Löscht den Cluster „lernen“ samt aller Daten in der Datenbank.
# cloud-provider-kind (Kapitel 19.3) wird in Schritt 1 in einem eigenen Terminal (neu) gestartet, und zwar mit
#   cloud-provider-kind --gateway-channel=disabled
# Getestet: Ohne die Option installiert es eigene Gateway-API-CRDs, und die Installation von Envoy Gateway
# scheitert. Ein laufendes cloud-provider-kind erkennt einen neu erstellten Cluster gleichen Namens nicht.
# Aufruf (aus dem Repository-Hauptordner):  bash skripte/cluster-neu-aufbauen.sh
set -euo pipefail
cd "$(dirname "$0")/.."
START=$(date +%s)
schritt() { printf '\n== [%4d s] %s ==\n' $(( $(date +%s) - START )) "$*"; }

# Vor dem Löschen prüfen, ob die eigenen Images des Overlays lokal vorliegen (gebaut wie in Kapitel 24.3).
FEHLT=0
for image in $(awk '/name: todo-/ {gsub(/[{},]/," "); for (i=1;i<=NF;i++) {if ($i=="name:") n=$(i+1); if ($i=="newTag:") print n ":" $(i+1)}}' \
                 todo/k8s/overlays/lernen/kustomization.yaml); do
  docker image inspect "$image" >/dev/null 2>&1 || { echo "Image $image fehlt lokal (bauen wie in Kapitel 24.3)." >&2; FEHLT=1; }
done
[[ $FEHLT -eq 0 ]] || exit 1

printf "Cluster „lernen“ wirklich löschen und neu aufbauen? Alle Daten gehen verloren. [ja/nein] "
read -r ANTWORT
[[ "$ANTWORT" == "ja" ]] || { echo "Abgebrochen."; exit 1; }

schritt "1. Cluster löschen und neu erstellen (Kapitel 13.8)"
kind delete cluster --name lernen
kind create cluster --config kind/lernen.yaml
echo
echo "Jetzt cloud-provider-kind in einem eigenen Terminal beenden (falls es läuft) und neu starten:"
echo "  cloud-provider-kind --gateway-channel=disabled"
echo "Unter WSL 2 mit Docker Desktop mit sudo davor (Anhang A.14)."
printf "Danach Enter drücken … "
read -r _
pgrep -f '^(\S*/)?cloud-provider-kind( |$)' >/dev/null || { echo "cloud-provider-kind läuft nicht."; exit 1; }

schritt "2. Plattform: Metrics Server, Envoy Gateway (Kapitel 21.1, 19.4)"
bash infrastruktur/metrics-server-installieren.sh
bash infrastruktur/envoy-gateway-installieren.sh

schritt "3. Infrastruktur: Gateway und TLS-Zertifikat (Kapitel 19.4, 19.6)"
kubectl apply -f infrastruktur/gateway.yaml
bash infrastruktur/tls-zertifikat-erzeugen.sh
kubectl -n infrastruktur wait --for=condition=Programmed gateway/haupt --timeout=300s

schritt "4. Zugangsdaten: geheim.env aus der Vorlage erzeugen, falls nicht vorhanden (Kapitel 17.3)"
GEHEIM=todo/k8s/overlays/lernen/geheim.env
if [[ ! -f "$GEHEIM" ]]; then
  sed -e "s/^DB_PASSWORD=.*/DB_PASSWORD=$(openssl rand -hex 16)/" \
      -e "s/^DB_APP_PASSWORD=.*/DB_APP_PASSWORD=$(openssl rand -hex 16)/" \
      "${GEHEIM}.example" > "$GEHEIM"
  echo "Neu erzeugt: $GEHEIM (zufällige Passwörter)"
else
  echo "Vorhanden: $GEHEIM"
fi

schritt "5. Eigene Images in die Nodes laden (lokaler Weg, Kapitel 14.3 und 26.4)"
for image in $(kubectl kustomize todo/k8s/overlays/lernen | awk '/image: todo-/{print $NF}' | sort -u); do
  kind load docker-image --name lernen "$image"
done

schritt "6. Anwendung ausrollen: Standardablauf (Kapitel 24.3)"
bash todo/k8s/ausrollen.sh

schritt "7. Abnahme (Kapitel 26.3)"
bash todo/k8s/abnahme.sh

schritt "Fertig"
