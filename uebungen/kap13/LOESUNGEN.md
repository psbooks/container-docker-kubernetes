# Lösungen zu Kapitel 13: Kubernetes-Architektur und Arbeitsweise

Aufgaben: [`AUFGABEN.md`](AUFGABEN.md).

**Übung 13.1** – Zuordnung:

1. etcd. Hier liegt der gewünschte Zustand.
2. API Server. Er prüft Anmeldung und Rechte jeder Anfrage.
3. Scheduler.
4. Container Runtime, beauftragt vom kubelet.
5. Controller Manager, genauer der zuständige Controller.
6. kubelet. Es meldet den Zustand seiner Container an den API Server.
7. API Server.
8. kubelet.

**Übung 13.2** – `kubectl apply` schickt das Manifest an den API Server. Er prüft Rechte und Gültigkeit und speichert den Inhalt von `spec`, den gewünschten Zustand, in etcd. Ein Controller bemerkt die neue Ressource. Für einen Pod wählt der Scheduler einen Node und trägt ihn ein. Das kubelet dieses Nodes sieht den Pod, lässt die Container Runtime die Container starten und meldet den Zustand zurück, der im `status` der Ressource landet. Ab jetzt vergleichen Controller und kubelet fortlaufend `spec` und `status`.

**Übung 13.3** – `kind create cluster --config kind/lernen.yaml`, danach:

```bash
kubectl get nodes
kubectl -n kube-system get pods
docker ps --filter name=lernen
```

`kubectl get nodes` zeigt drei Nodes. In `kube-system` laufen API Server, etcd, Scheduler und Controller Manager als Pods mit dem Namen des Control-Plane-Nodes. `docker ps` zeigt die drei Nodes als Container.

**Übung 13.4** – `kubectl -n kube-system delete pod <name>` löscht einen Pod des Cluster-DNS, den Namen liefert `kubectl -n kube-system get pods -l k8s-app=kube-dns`. Mit `-l k8s-app=kube-dns` statt des Namens wären es beide. Kurz darauf ist ein neuer da, denn ein Deployment verlangt eine bestimmte Anzahl, und sein Controller gleicht ab. Kubernetes prüft dabei, ob die Pods laufen und ob die Prüfungen melden, dass sie gesund und bereit sind. CoreDNS bringt solche Prüfungen mit, die Probes aus Kapitel 20. Ob ein bestimmter Name tatsächlich richtig aufgelöst wird, prüft Kubernetes nicht. Das zeigt erst ein Test aus einem Pod, etwa mit `getent hosts` (Kapitel 16.4).

**Übung 13.5** – Eine eigene Datei mit zwei Dokumenten, getrennt durch `---`, beide mit `app.kubernetes.io/part-of`. Im Repository liegt sie unter `uebungen/kap13/loesung-13-5/namespaces.yaml`, `todo` mit dem Wert `todo`, `uebung` mit `lernen` wie in Abschnitt 13.4. Anlegen mit `kubectl apply -f`, auflisten mit `kubectl get namespaces -l app.kubernetes.io/part-of`. Wer verschiedene Werte für `part-of` vergibt, kann mit `-l app.kubernetes.io/part-of=todo` gezielt einen auswählen.

**Übung 13.6** – Zuerst den aktuellen Context prüfen (`kubectl config current-context`) und ausdrücklich den richtigen wählen. Dann mit `kubectl get` im Ziel-Namespace ansehen, was gelöscht würde. Gelöscht wird gezielt, mit `-n` und einem Selektor oder Namen, nicht mit einem Sammelbefehl auf Verdacht. Eine Kennzeichnung des Contexts im Prompt (Anhang A.11) beugt Verwechslungen vor. Ein typischer Denkfehler ist, sich auf den zuletzt verwendeten Context zu verlassen.

**Übung 13.7** – `kubectl explain pod.metadata` listet die erlaubten Felder, darunter `name`, `namespace`, `labels` und `annotations`. `kubectl explain pod.metadata.annotations` zeigt den Typ `map[string]string`, also eine Zuordnung von Texten zu Texten.
