# Übungen zu Kapitel 3: Docker kennenlernen und einrichten

Verweise auf Kapitel, Abschnitte und Abbildungen beziehen sich auf das Buch, Pfade auf die Wurzel des Repositorys. Im Buch stehen davon die Übungen 3.1, 3.4, 3.5. Lösungen: [`LOESUNGEN.md`](LOESUNGEN.md). (V) = Verständnis, (A) = Anwendung, (T) = Analyse und Transfer.

**Übung 3.1 (V)** – Die folgenden Aussagen jeweils einer Komponente zuordnen (CLI, Daemon, Registry, Image, Container) und die Zuordnung begründen:

1. Lädt Images auf Anfrage herunter und hält sie zum Abruf bereit.
2. Ist schreibgeschützt und dient als Vorlage.
3. Läuft im Hintergrund und verwaltet alle Container des Rechners.
4. Wird im Terminal aufgerufen und zeigt Ergebnisse an.
5. Hat einen eigenen Zustand und endet, wenn sein Hauptprozess endet.

**Übung 3.2 (V)** – Die Schritte von `docker run` für den Fall beschreiben, dass das Image bereits auf dem Rechner liegt.

**Übung 3.3 (A)** – Die eigene Installation prüfen und die Werte festhalten: Version von Client und Server, Prozessorarchitektur und Kernel-Version aus `docker info`, Version von Compose. Die Werte mit der Versionsmatrix aus Kapitel 0.4 abgleichen.

**Übung 3.4 (A)** – Das Experiment aus Abschnitt 3.6 mit dem Image einer anderen Distribution wiederholen, zum Beispiel `ubuntu:24.04`. Festhalten, was sich ändert und was gleich bleibt, und begründen, warum.

**Übung 3.5 (T)** – Für die folgenden drei Meldungen jeweils angeben, welche Komponente aus Abb. 3.1 betroffen ist und was der erste Prüfschritt wäre:

1. `permission denied while trying to connect to the docker API at unix:///var/run/docker.sock`
2. `pull access denied for postgress, repository does not exist or may require 'docker login'`
3. `failed to connect to the docker API at unix:///var/run/docker.sock; check if the path is correct and if the daemon is running`
