#!/usr/bin/env bash
# Prüft die Arbeitsumgebung für das Buch (Anhang A.17). Ändert nichts am System.
# Aufruf: bash skripte/pruefe-umgebung.sh
set -uo pipefail

OK=0; WARN=0; FEHLER=0
ok()     { printf '  [ OK ]    %s\n' "$*"; OK=$((OK+1)); }
warn()   { printf '  [WARN]    %s\n' "$*"; WARN=$((WARN+1)); }
fehler() { printf '  [FEHLER]  %s\n' "$*"; FEHLER=$((FEHLER+1)); }

echo "== System =="
. /etc/os-release
echo "  ${PRETTY_NAME}, Kernel $(uname -r), $(uname -m)"
MEM_GB=$(awk '/MemTotal/ {printf "%.0f", $2/1024/1024}' /proc/meminfo)
FREI_GB=$(awk '/MemAvailable/ {printf "%.1f", $2/1024/1024}' /proc/meminfo)
if   (( MEM_GB >= 15 )); then ok "Arbeitsspeicher ${MEM_GB} GB (verfügbar ${FREI_GB} GB)"
elif (( MEM_GB >= 7 ));  then warn "Arbeitsspeicher ${MEM_GB} GB – Minimum erreicht, ab Kapitel 12 knapp (verfügbar ${FREI_GB} GB)"
else fehler "Arbeitsspeicher ${MEM_GB} GB – unter dem Minimum von 8 GB"; fi
FREI_PLATTE=$(df -BG --output=avail "${HOME}" | tail -1 | tr -dc '0-9')
(( FREI_PLATTE >= 30 )) && ok "Freier Speicherplatz ${FREI_PLATTE} GB" || warn "Nur ${FREI_PLATTE} GB frei (empfohlen 30 GB)"
if grep -qi microsoft /proc/version; then ok "WSL 2 – Virtualisierung übernimmt Windows (Anhang A.3)"
else grep -qE 'vmx|svm' /proc/cpuinfo && ok "Virtualisierungsunterstützung der CPU vorhanden" || warn "Keine Virtualisierungsunterstützung erkannt"; fi

echo
echo "== Werkzeuge =="
pruefe() {  # $1 Befehl, $2 Versionsaufruf, $3 ab Kapitel
  if command -v "$1" >/dev/null 2>&1; then ok "$1: $(eval "$2" 2>/dev/null | head -1)"
  else fehler "$1 fehlt (benötigt ab Kapitel $3, Installation: Anhang A)"; fi
}
pruefe git     "git --version"                    3
pruefe docker  "docker --version"                 3
pruefe kubectl "kubectl version --client"         13
pruefe kind    "kind version"                     13
pruefe helm    "helm version --short"             19
command -v cloud-provider-kind >/dev/null && ok "cloud-provider-kind vorhanden" || warn "cloud-provider-kind fehlt (ab Kapitel 19, Anhang A.14)"
command -v kustomize >/dev/null && ok "kustomize: $(kustomize version 2>/dev/null)" || warn "kustomize (eigenständig) fehlt – nur für kustomize edit nötig (Kapitel 24.3)"
command -v curl >/dev/null && ok "curl vorhanden" || warn "curl fehlt"
command -v jq   >/dev/null && ok "jq vorhanden"   || warn "jq fehlt (optional, Anhang A.16)"

echo
echo "== Docker =="
if command -v docker >/dev/null 2>&1; then
  if docker version >/dev/null 2>&1; then
    ok "Daemon erreichbar (Server $(docker version --format '{{.Server.Version}}'))"
    docker compose version >/dev/null 2>&1 && ok "Compose-Plugin: $(docker compose version --short)" || fehler "Compose-Plugin fehlt"
    docker buildx version >/dev/null 2>&1 && ok "Buildx vorhanden" || warn "Buildx fehlt"
    STORE=$(docker info --format '{{.DriverStatus}}' 2>/dev/null)
    [[ "${STORE}" == *io.containerd.snapshotter* ]] && ok "Image-Speicher: containerd (Standard ab Engine 29)" || warn "Image-Speicher: klassisch (Ausgaben können vom Buch abweichen, Kapitel 5.3)"
    LOGDRV=$(docker info --format '{{.LoggingDriver}}')
    ok "Logtreiber: ${LOGDRV}"
  else
    if id -nG | grep -qw docker; then fehler "Daemon nicht erreichbar – läuft der Dienst? (sudo systemctl status docker)"
    else fehler "Kein Zugriff auf den Daemon – Benutzer nicht in Gruppe docker oder nicht neu angemeldet (Kapitel 3.7)"; fi
  fi
fi

echo
echo "== kubectl und Cluster =="
if command -v kubectl >/dev/null 2>&1; then
  CTX=$(kubectl config current-context 2>/dev/null || true)
  if [[ -n "${CTX}" ]]; then
    ok "Aktueller Context: ${CTX}"
    if kubectl version >/dev/null 2>&1; then
      C=$(kubectl version 2>/dev/null | sed -n 's/^Client Version: v1\.\([0-9]*\).*/\1/p')
      S=$(kubectl version 2>/dev/null | sed -n 's/^Server Version: v1\.\([0-9]*\).*/\1/p')
      if [[ -n "${C}" && -n "${S}" ]]; then
        D=$(( C > S ? C - S : S - C ))
        (( D <= 1 )) && ok "Versionsabstand kubectl/Cluster: ${D} Nebenversion(en)" || fehler "kubectl und Cluster liegen ${D} Nebenversionen auseinander (erlaubt: 1)"
      fi
    else warn "Context gesetzt, Cluster aber nicht erreichbar"; fi
  else warn "Kein Cluster konfiguriert (normal vor Kapitel 13)"; fi
fi

echo
printf 'Ergebnis: %d OK, %d Warnungen, %d Fehler\n' "${OK}" "${WARN}" "${FEHLER}"
(( FEHLER == 0 ))
