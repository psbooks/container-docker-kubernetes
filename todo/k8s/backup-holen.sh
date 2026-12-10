#!/usr/bin/env bash
# Kopiert die neueste Sicherung vom Backup-PVC auf den Rechner (Kapitel 18.8, 26.9)
# Aufruf: bash backup-holen.sh [zielordner]          Standard: todo/backups
# Ein angegebener Zielordner gilt relativ zum aktuellen Ordner, nicht zum Ordner des Skripts.
set -euo pipefail
ZIEL="${1:-$(dirname "$0")/../backups}"; mkdir -p "$ZIEL"; ZIEL="$(cd "$ZIEL" && pwd)"
cd "$(dirname "$0")"
# Kurzlebiger Hilfs-Pod mit eingebundenem PVC; Sicherheitskontext passend zum Standard „eingeschränkt“ (23.6)
kubectl -n todo apply -f - >/dev/null <<'YAML'
apiVersion: v1
kind: Pod
metadata:
  name: backup-holen
  namespace: todo
  labels: { app.kubernetes.io/name: todo-backup-holen, app.kubernetes.io/component: backup, app.kubernetes.io/part-of: todo }
spec:
  automountServiceAccountToken: false
  securityContext: { runAsNonRoot: true, runAsUser: 999, runAsGroup: 999, seccompProfile: { type: RuntimeDefault } }
  containers:
    - name: holen
      image: postgres:18
      command: ["sleep", "300"]
      securityContext: { allowPrivilegeEscalation: false, readOnlyRootFilesystem: true, capabilities: { drop: [ALL] } }
      volumeMounts: [ { name: backup, mountPath: /backup, readOnly: true } ]
  volumes: [ { name: backup, persistentVolumeClaim: { claimName: backup } } ]
YAML
kubectl -n todo wait --for=condition=Ready pod/backup-holen --timeout=120s >/dev/null
DATEI="$(kubectl -n todo exec backup-holen -- sh -c 'ls -1t /backup/todo-*.sql | head -1')"
# kubectl cp meldet „Removing leading `/´“ auf der Standardausgabe – harmlos, hier unterdrückt
kubectl -n todo cp "backup-holen:${DATEI}" "${ZIEL}/$(basename "$DATEI")" >/dev/null 2>&1
kubectl -n todo delete pod backup-holen --wait=false >/dev/null
echo "${ZIEL}/$(basename "$DATEI")"
