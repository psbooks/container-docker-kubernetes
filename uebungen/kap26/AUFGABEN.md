# Übungen zu Kapitel 26: Die To-do-Anwendung auf Kubernetes

Verweise auf Kapitel, Abschnitte und Abbildungen beziehen sich auf das Buch, Pfade auf die Wurzel des Repositorys. Im Buch stehen davon die Übungen 26.2, 26.3, 26.6. Lösungen: [`LOESUNGEN.md`](LOESUNGEN.md). (V) = Verständnis, (A) = Anwendung, (T) = Analyse und Transfer.

**Übung 26.1 (A)** – Den Test auf der grünen Wiese durchführen und jede Abweichung und jeden Handgriff dokumentieren, der nicht im Repository beschrieben ist.

**Übung 26.2 (T)** – Drei Fehlerfälle aus Abschnitt 26.7 bearbeiten, ohne vorher in ihre Dateien zu schauen, jeweils mit Diagnoseprotokoll. Die Auswahl übernimmt jemand anderes oder ein Zufallsgenerator.

**Übung 26.3 (A)** – Die Priorität in der Oberfläche anzeigen und ändern lassen, als Oberfläche 1.3.0. Der Patch liegt unter `uebungen/kap26/uebung-26-3/prioritaet-oberflaeche.patch`. Release und Rollout ohne Unterbrechung durchführen. Das fertige Image `todo-frontend:1.3.0` in GHCR (Anhang G.3) dient nur zum Vergleich, gebaut wird es in dieser Übung selbst.

**Übung 26.4 (T)** – Die Produktionslücken aus Abschnitt 26.10 für einen Betrieb mit 200 Nutzern ordnen und die ersten drei Maßnahmen begründen.

**Übung 26.5 (T)** – Ein Entscheidungsdokument für eine eigene Abweichung von den Entscheidungen des Buchs schreiben, etwa Helm statt Kustomize für die eigene Anwendung oder die Migration beim Start der API.

**Übung 26.6 (T)** – Nach einem „Neustart des Clusters“ startet die To-do-Anwendung, aber alle Aufgaben sind weg. Erklären, was vermutlich passiert ist und wie es sich hätte verhindern lassen.
