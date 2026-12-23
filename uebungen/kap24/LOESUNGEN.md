# Lösungen zu Kapitel 24: Wiederverwendbare Deployments mit Kustomize und Helm

Aufgaben: [`AUFGABEN.md`](AUFGABEN.md).

**Übung 24.1** – Ordner `todo/k8s/overlays/test` mit einer Kopie von `geheim.env` aus `overlays/lernen`, denn der Generator liest die Datei aus dem Ordner des Overlays, und dieser `kustomization.yaml`:

```yaml
apiVersion: kustomize.config.k8s.io/v1beta1
kind: Kustomization
resources:
  - ../../base
  - ../../migration
secretGenerator:
  - name: todo-db
    namespace: todo
    envs: [geheim.env]
    options:
      labels: { app.kubernetes.io/name: todo-db, app.kubernetes.io/component: konfiguration, app.kubernetes.io/part-of: todo }
images:
  - { name: todo-api, newTag: 1.1.0 }
  - { name: todo-frontend, newTag: 1.1.0 }
  - { name: todo-migration, newTag: 1.1.0 }
configMapGenerator:
  - name: todo-config
    behavior: merge
    literals:
      - Logging__LogLevel__Default=Debug
patches:
  - target: { kind: Deployment, name: frontend }
    patch: |-
      - { op: replace, path: /spec/replicas, value: 2 }
  # Pool-Rechnung wie im Overlay lernen (Kapitel 24.3): 4 API-Pods × 20 Verbindungen < 100
  - target: { kind: HorizontalPodAutoscaler, name: api }
    patch: |-
      - { op: replace, path: /spec/maxReplicas, value: 4 }
```

Der Patch für den Autoscaler gehört dazu, weil die Basis bis zu 6 API-Pods erlaubt und das mit dem Pool von 20 Verbindungen mehr wären, als PostgreSQL annimmt (Kapitel 24.3). Der Migrations-Job behält den Namen mit dem Versions-Suffix aus `todo/k8s/migration`, obwohl er hier das Image 1.1.0 nutzt. Für ein echtes Ausrollen wäre das Suffix anzupassen. Nachweis mit `kubectl kustomize todo/k8s/overlays/test` und einem Vergleich mit dem Overlay `lernen`, etwa über `diff <(kubectl kustomize todo/k8s/overlays/lernen) <(kubectl kustomize todo/k8s/overlays/test)`. Sichtbar werden Tags, Replikas und ein anderer Name der ConfigMap. Im Repository liegt die Lösung unter `uebungen/kap24/loesung-24-1/`, mit Pfaden, die von dort auf `todo/k8s/` zeigen.

**Übung 24.2** – Log-Stufe in `todo/k8s/base/kustomization.yaml` ändern, `kubectl diff -k todo/k8s/overlays/lernen` zeigt einen neuen Namen der ConfigMap und geänderte Pod-Vorlagen. Nach dem Standardablauf laufen API und Datenbank mit neuen Pods und der neuen Konfiguration, die Migration läuft mit ihr erneut, und der nächste Lauf des CronJobs nutzt sie ebenfalls. Ohne Generator wäre ein `rollout restart` von Hand nötig gewesen.

**Übung 24.3** – Das neue Label landet auch in den Selektoren der Deployments, und Selektoren bestehender Deployments sind unveränderlich. `apply` meldet `spec.selector: Invalid value … field is immutable`. Korrektur: `includeSelectors: false` an der Label-Angabe.

**Übung 24.4** – `helm install demo charts/laufzeitinfo -n uebung`, `helm upgrade demo charts/laufzeitinfo -n uebung --set image.tag=1.1.0`, `helm history demo -n uebung`, `helm rollback demo 1 -n uebung`. Die Logs der Pods zeigen nacheinander `[1.0.0]`, `[1.1.0]` und wieder `[1.0.0]`. Der Rollback erscheint in der Historie als neue Revision 3. Zum Schluss entfernt `helm uninstall demo -n uebung` das Release.

**Übung 24.5** – `infrastruktur/envoy-gateway-installieren.sh` mit fester Version und `infrastruktur/envoy-gateway-werte.yaml`. Vergleich zweier Versionen:

```bash
helm template eg oci://docker.io/envoyproxy/gateway-helm --version v1.9.4 \
  -n envoy-gateway-system -f infrastruktur/envoy-gateway-werte.yaml > alt.yaml
helm template eg oci://docker.io/envoyproxy/gateway-helm --version v1.10.0 \
  -n envoy-gateway-system -f infrastruktur/envoy-gateway-werte.yaml > neu.yaml
diff alt.yaml neu.yaml
```

Besonders aufmerksam gelesen werden geänderte Rollen, Images und Ressourcendefinitionen. Zwischen v1.9.4 und v1.10.0 unterscheiden sich nur die Images und die Versionsangaben in den Labels. Für die Ressourcendefinitionen gibt es einen eigenen Befehl, `helm show crds`, denn `helm template` gibt sie ohne die Option `--include-crds` nicht aus. Dort ändern sich zwischen diesen Versionen sieben Ressourcendefinitionen von Envoy Gateway.

**Übung 24.6** – Monitoring-System eines Herstellers: Helm, weil der Hersteller ein gepflegtes Chart anbietet. Eigene Anwendung in drei Umgebungen: Kustomize mit Basis und drei Overlays. Einmaliges Übungsbeispiel: direkte Manifeste, jede weitere Ebene wäre Aufwand ohne Nutzen.
