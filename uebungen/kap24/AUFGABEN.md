# Übungen zu Kapitel 24: Wiederverwendbare Deployments mit Kustomize und Helm

Verweise auf Kapitel, Abschnitte und Abbildungen beziehen sich auf das Buch, Pfade auf die Wurzel des Repositorys. Im Buch stehen davon die Übungen 24.1, 24.3, 24.4. Lösungen: [`LOESUNGEN.md`](LOESUNGEN.md). (V) = Verständnis, (A) = Anwendung, (T) = Analyse und Transfer.

**Übung 24.1 (A)** – Ein Overlay `test` anlegen, mit zwei Frontend-Pods, eigener Log-Stufe und einem anderen Image-Tag, und die Unterschiede im gerenderten YAML nachweisen.

**Übung 24.2 (A)** – Die Log-Stufe in der Quelle der ConfigMap ändern und zeigen, dass dadurch automatisch ein Rollout entsteht.

**Übung 24.3 (T)** – Ein Teammitglied ergänzt über die gemeinsamen Labels ein neues Label für alle Ressourcen, danach scheitert jedes `apply`. Die Ursache erklären und beheben.

**Übung 24.4 (A)** – Das Chart `laufzeitinfo` installieren, von 1.0.0 auf 1.1.0 aktualisieren und wieder zurückrollen.

**Übung 24.5 (A)** – Envoy Gateway mit fester Chart-Version und eigener Werte-Datei installieren und die gerenderten Manifeste zweier Chart-Versionen vergleichen.

**Übung 24.6 (T)** – Für drei Fälle zwischen Kustomize, Helm und direkten Manifesten wählen und die Wahl begründen: das Monitoring-System eines Herstellers, die eigene Anwendung in drei Umgebungen, ein einmaliges Übungsbeispiel.
