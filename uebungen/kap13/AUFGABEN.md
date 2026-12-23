# Übungen zu Kapitel 13: Kubernetes-Architektur und Arbeitsweise

Verweise auf Kapitel, Abschnitte und Abbildungen beziehen sich auf das Buch, Pfade auf die Wurzel des Repositorys. Im Buch stehen davon die Übungen 13.1, 13.3, 13.4. Lösungen: [`LOESUNGEN.md`](LOESUNGEN.md). (V) = Verständnis, (A) = Anwendung, (T) = Analyse und Transfer.

**Übung 13.1 (V)** – Die folgenden Aufgaben jeweils einer Komponente zuordnen (API Server, etcd, Scheduler, Controller Manager, kubelet, Container Runtime):

1. Speichert, dass ein bestimmter Pod existieren soll.
2. Prüft, ob ein Benutzer eine Ressource anlegen darf.
3. Wählt den Node für einen neuen Pod.
4. Startet den Prozess eines Containers.
5. Bemerkt, dass ein Pod fehlt, und legt einen neuen an.
6. Meldet, dass ein Container abgestürzt ist.
7. Nimmt die Anfrage von `kubectl get pods` entgegen.
8. Startet einen abgestürzten Container auf dem Node neu.

**Übung 13.2 (V)** – Den Weg eines Manifests von `kubectl apply` bis zum laufenden Container anhand von Abb. 13.3 beschreiben, mit der Rolle von `spec` und `status`.

**Übung 13.3 (A)** – Den kind-Cluster erstellen, die Komponenten der Control Plane als Pods und die Nodes als Container auf dem Host finden. Die Befehle festhalten.

**Übung 13.4 (A)** – Einen Pod des Cluster-DNS löschen. Erklären, warum ein neuer entsteht und was Kubernetes dabei nicht prüft.

**Übung 13.5 (A)** – Die Namespaces `todo` und `uebung` in einer gemeinsamen Datei mit empfohlenen Labels anlegen und sie mit einem Selektor auflisten.

**Übung 13.6 (T)** – Ein Kollege hat drei Contexts in seiner kubeconfig und möchte „schnell den Test-Namespace aufräumen“. Ein sicheres Vorgehen beschreiben.

**Übung 13.7 (A)** – Mit `kubectl explain` herausfinden, welche Felder in `metadata` erlaubt sind und welchen Typ `annotations` hat.
