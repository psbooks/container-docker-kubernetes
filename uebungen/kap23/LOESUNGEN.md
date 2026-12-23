# Lösungen zu Kapitel 23: Sicherheit von Containern und Kubernetes

Aufgaben: [`AUFGABEN.md`](AUFGABEN.md).

**Übung 23.1** – Eine begründete Reihenfolge:

1. Docker-Socket eingebunden: Wer den Container übernimmt, kontrolliert den Host und alle Container darauf.
2. Privilegierter Container: praktisch keine Isolation mehr.
3. Standard-ServiceAccount mit Clusterrechten: Wer einen beliebigen Pod im Namespace übernimmt, kontrolliert den Cluster.
4. Datenbank per LoadBalancer veröffentlicht: von außen direkt angreifbar.
5. Secret im Manifest: Das Passwort steht im Repository und gilt als bekannt.

Die Plätze 1 bis 3 lassen sich je nach Begründung tauschen. Entscheidend ist, dass Auswirkung und Ausnutzbarkeit betrachtet werden. Alle fünf Punkte müssen behoben werden, und das Passwort aus Punkt 5 muss sofort geändert werden.

**Übung 23.2** – `bash skripte/scannen.sh todo-api:1.2.0` und `bash skripte/scannen.sh todo-api-minimal:1.2.0`, oder mit der eigenen Version. Im Test: 69 Befunde in 29 Paketen gegenüber 32 Befunden in 7 Paketen, keine kritischen oder hohen. Bei der Standardvariante gab es Befunde mit verfügbarer Korrektur, ein Neubau mit aktuellem Basis-Image behebt sie. Die eigenen Zahlen hängen vom Datum ab.

**Übung 23.3** – Vorschau mit `kubectl label --dry-run=server --overwrite ns <namespace> pod-security.kubernetes.io/enforce=restricted`, danach das Label `warn`. Für jeden Workload den Sicherheitskontext ergänzen: `runAsNonRoot`, `seccompProfile: RuntimeDefault`, `allowPrivilegeEscalation: false`, `capabilities.drop: [ALL]`, bei PostgreSQL zusätzlich `runAsUser`, `runAsGroup` und `fsGroup` 999 und `emptyDir` für Socket und `/tmp`. Wenn kein `apply` mehr warnt, das Label `enforce` setzen und alle Pods neu starten lassen. Beendete Pods aus der Zeit davor, etwa von alten Backup-Jobs, lösen beim Setzen noch eine Warnung aus; wer sie vorher löscht, bekommt keine (Abschnitt 23.6). Nachweis: Alle Pods laufen, ein `apply` erzeugt keine Warnung.

**Übung 23.4** – Role und RoleBinding nach `todo/k8s/rolle-lesen.yaml` (ab Kapitel 24 unter `todo/k8s/base/`). Prüfung mit `kubectl auth can-i … --as ben`: `list pods`, `get pods --subresource=log` und `get deployments` ergeben `yes`, `get secrets`, `delete pods` und `create pods --subresource=exec` ergeben `no`. Ein typischer Fehler ist `resources: ["*"]`, womit auch Secrets lesbar wären.

**Übung 23.5** – NetworkPolicies nach `todo/k8s/netzwerk.yaml` (ab Kapitel 24 unter `todo/k8s/base/`). Positivtest: Anwendung über das Gateway funktioniert, Lasttest ohne Fehler. Negativtest aus `uebung`: `pg_isready -h db.todo -t 5` meldet „no response“, ein Aufruf von `http://api.todo:8080` läuft in das Zeitlimit. Bei bestehenden Verbindungen kann die Wirkung verzögert eintreten, weil offene Verbindungen im Pool weiterlaufen.

**Übung 23.6** – Die Aussage ist zu optimistisch. Namespaces gliedern und sind die Einheit für Rollen. Ohne RBAC, das Rechte auf Namespaces beschränkt, ohne NetworkPolicies, die Verkehr zwischen Namespaces unterbinden, und ohne Pod-Sicherheitsstandards, die gefährliche Pods verhindern, trennen sie die Teams nicht. Selbst dann teilen sich alle Pods die Nodes und ihren Kernel. Für eine harte Trennung braucht es getrennte Nodes oder getrennte Cluster.
