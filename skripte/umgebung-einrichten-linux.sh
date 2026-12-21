#!/usr/bin/env bash
# Richtet die Testumgebung für das Buch auf Ubuntu bzw. Linux Mint ein:
#   Docker Engine + Compose-Plugin (offizielles Docker-Paketarchiv), kubectl, kind, Helm.
# Aufruf (mit eigenem Benutzer, nicht als root):
#   bash skripte/umgebung-einrichten-linux.sh            # installiert alles
#   bash skripte/umgebung-einrichten-linux.sh --docker-gruppe   # zusätzlich Benutzer in Gruppe docker
# Das Skript fragt über sudo nach dem Passwort. Es lädt nur aus offiziellen Quellen
# und prüft die Prüfsummen der heruntergeladenen Programme.
set -euo pipefail

# Versionen: fest nach der Versionsmatrix. Leer gesetzt (z. B. KIND_VERSION= bash …) wird die aktuelle Version
# aus der offiziellen Quelle ermittelt – dann weicht die Umgebung vom Buch ab.
KUBECTL_VERSION="${KUBECTL_VERSION:-v1.37.2}"   # Versionsmatrix (Anhang G.7)
KIND_VERSION="${KIND_VERSION:-v0.33.0}"         # Versionsmatrix
HELM_VERSION="${HELM_VERSION:-v4.3.2}"         # Versionsmatrix

DOCKER_GRUPPE=false
[[ "${1:-}" == "--docker-gruppe" ]] && DOCKER_GRUPPE=true

if [[ $EUID -eq 0 ]]; then
  echo "Bitte nicht als root starten – das Skript ruft sudo selbst auf." >&2
  exit 1
fi

. /etc/os-release
CODENAME="${UBUNTU_CODENAME:-${VERSION_CODENAME:-}}"
echo "System: ${PRETTY_NAME} (Ubuntu-Basis: ${CODENAME})"
if [[ "${ID}" != "ubuntu" && "${ID_LIKE:-}" != *ubuntu* ]]; then
  echo "Nur für Ubuntu und Ubuntu-basierte Systeme gedacht." >&2
  exit 1
fi
[[ "${ID}" != "ubuntu" ]] && echo "Hinweis: ${NAME} wird von Docker nicht offiziell unterstützt; es wird das Ubuntu-Paketarchiv für '${CODENAME}' verwendet (Anhang A.6)."

ARCH_DEB="$(dpkg --print-architecture)"          # amd64 oder arm64
case "${ARCH_DEB}" in
  amd64|arm64) ;;
  *) echo "Architektur ${ARCH_DEB} wird nicht unterstützt." >&2; exit 1 ;;
esac

TMP="$(mktemp -d)"
trap 'rm -rf "${TMP}"' EXIT

latest_github() {  # $1 = owner/repo -> Tag der neuesten Version
  curl -fsSLI -o /dev/null -w '%{url_effective}' "https://github.com/$1/releases/latest" | sed 's#.*/tag/##'
}

echo
echo "== 0. Hilfsprogramme (curl, jq) =="
# Fehler fremder Paketquellen (z. B. abgelaufener Schlüssel) sollen die Einrichtung nicht abbrechen.
sudo apt-get update || echo "WARNUNG: apt-get update meldete Fehler bei anderen Paketquellen (siehe oben) – fahre fort."
sudo apt-get -o DPkg::Lock::Timeout=600 install -y ca-certificates curl jq

echo
echo "== 1. Docker Engine und Compose-Plugin =="
if command -v docker >/dev/null 2>&1; then
  echo "Docker ist bereits installiert: $(docker --version)"
else
  sudo install -m 0755 -d /etc/apt/keyrings
  sudo curl -fsSL https://download.docker.com/linux/ubuntu/gpg -o /etc/apt/keyrings/docker.asc
  sudo chmod a+r /etc/apt/keyrings/docker.asc
  echo "deb [arch=${ARCH_DEB} signed-by=/etc/apt/keyrings/docker.asc] https://download.docker.com/linux/ubuntu ${CODENAME} stable" \
    | sudo tee /etc/apt/sources.list.d/docker.list >/dev/null
  # Nur die Docker-Quelle aktualisieren – dieser Schritt muss fehlerfrei sein.
  sudo apt-get update -o Dir::Etc::sourcelist=/etc/apt/sources.list.d/docker.list \
    -o Dir::Etc::sourceparts=- -o APT::Get::List-Cleanup=0
  sudo apt-get -o DPkg::Lock::Timeout=600 install -y docker-ce docker-ce-cli containerd.io docker-buildx-plugin docker-compose-plugin
fi

echo
echo "== 2. Log-Rotation für Docker (Kapitel 4.4) =="
if ! systemctl cat docker.service >/dev/null 2>&1; then
  # Docker läuft nicht als eigener Dienst auf diesem System, etwa Docker Desktop unter WSL 2 (Anhang A.5).
  echo "Kein Docker-Dienst auf diesem System (z. B. Docker Desktop) – übersprungen."
  echo "Docker Desktop nutzt den Logtreiber local, der die Logdateien selbst begrenzt."
elif [[ ! -f /etc/docker/daemon.json ]]; then
  echo '{ "log-driver": "json-file", "log-opts": { "max-size": "10m", "max-file": "3" } }' \
    | sudo tee /etc/docker/daemon.json >/dev/null
  sudo systemctl restart docker
  echo "Log-Rotation eingerichtet."
else
  echo "/etc/docker/daemon.json existiert bereits – nicht verändert."
fi

if $DOCKER_GRUPPE; then
  echo
  echo "== 3. Benutzer in Gruppe docker =="
  echo "ACHTUNG: Mitglieder der Gruppe docker haben faktisch Root-Rechte auf diesem Rechner (Kapitel 3.4)."
  sudo usermod -aG docker "${USER}"
  echo "Erledigt. Wirksam erst nach Ab- und Anmelden (oder Neustart)."
fi

echo
echo "== 4. kubectl =="
[[ -z "${KUBECTL_VERSION}" ]] && KUBECTL_VERSION="$(curl -fsSL https://dl.k8s.io/release/stable.txt)"
curl -fsSLo "${TMP}/kubectl" "https://dl.k8s.io/release/${KUBECTL_VERSION}/bin/linux/${ARCH_DEB}/kubectl"
curl -fsSLo "${TMP}/kubectl.sha256" "https://dl.k8s.io/release/${KUBECTL_VERSION}/bin/linux/${ARCH_DEB}/kubectl.sha256"
echo "$(cat "${TMP}/kubectl.sha256")  ${TMP}/kubectl" | sha256sum --check --quiet
sudo install -m 0755 "${TMP}/kubectl" /usr/local/bin/kubectl
echo "kubectl ${KUBECTL_VERSION} installiert."

echo
echo "== 5. kind =="
[[ -z "${KIND_VERSION}" ]] && KIND_VERSION="$(latest_github kubernetes-sigs/kind)"
curl -fsSLo "${TMP}/kind" "https://kind.sigs.k8s.io/dl/${KIND_VERSION}/kind-linux-${ARCH_DEB}"
curl -fsSLo "${TMP}/kind.sha256sum" "https://kind.sigs.k8s.io/dl/${KIND_VERSION}/kind-linux-${ARCH_DEB}.sha256sum"
echo "$(cut -d' ' -f1 "${TMP}/kind.sha256sum")  ${TMP}/kind" | sha256sum --check --quiet
sudo install -m 0755 "${TMP}/kind" /usr/local/bin/kind
echo "kind ${KIND_VERSION} installiert."

echo
echo "== 6. Helm =="
[[ -z "${HELM_VERSION}" ]] && HELM_VERSION="$(latest_github helm/helm)"
HELM_TGZ="helm-${HELM_VERSION}-linux-${ARCH_DEB}.tar.gz"
curl -fsSLo "${TMP}/${HELM_TGZ}" "https://get.helm.sh/${HELM_TGZ}"
curl -fsSLo "${TMP}/${HELM_TGZ}.sha256sum" "https://get.helm.sh/${HELM_TGZ}.sha256sum"
( cd "${TMP}" && sha256sum --check --quiet "${HELM_TGZ}.sha256sum" )
tar -xzf "${TMP}/${HELM_TGZ}" -C "${TMP}"
sudo install -m 0755 "${TMP}/linux-${ARCH_DEB}/helm" /usr/local/bin/helm
echo "Helm ${HELM_VERSION} installiert."

echo
echo "== Fertig. Installierte Versionen (für die Versionsmatrix notieren): =="
docker --version
docker compose version
kubectl version --client 2>/dev/null | head -1
kind version
helm version --short
echo
echo "Nächster Schritt: bash skripte/pruefe-umgebung.sh"
