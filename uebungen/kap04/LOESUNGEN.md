# Lösungen zu Kapitel 4: Container erstellen, starten und verwalten

Aufgaben: [`AUFGABEN.md`](AUFGABEN.md).

**Übung 4.1** – Ablauf mit den Zuständen:

```bash
docker run -d --name web nginx:1.30-alpine     # Up …        → running
docker stop web                                  # Exited (0) → exited
docker start web                                 # Up …        → running
docker rm -f web                                 # nicht mehr in der Liste
```

Nach jedem Schritt zeigt `docker ps -a` den Zustand in der Spalte `STATUS`. Wer `docker rm` ohne `-f` auf einen laufenden Container anwendet, bekommt eine Fehlermeldung und muss erst stoppen.

**Übung 4.2** – Beide Wege:

```bash
docker run --name ohne ghcr.io/psbooks/laufzeitinfo:1.0.0; echo $?            # 0
docker run --name mit ghcr.io/psbooks/laufzeitinfo:1.0.0 --fehler; echo $?    # 1
docker ps -a --filter name=ohne --filter name=mit              # Exited (0) und Exited (1)
docker inspect -f '{{.State.ExitCode}}' mit                    # 1
docker rm ohne mit
```

**Übung 4.3** – Zwei Container auf verschiedenen Hostports, beide nur lokal:

```bash
docker run -d --name web1 -p 127.0.0.1:8081:80 nginx:1.30-alpine
docker run -d --name web2 -p 127.0.0.1:8082:80 nginx:1.30-alpine
curl -s -o /dev/null -w '%{http_code}\n' http://127.0.0.1:8081/
curl -s -o /dev/null -w '%{http_code}\n' http://127.0.0.1:8082/
docker logs web1 | tail -1
docker logs web2 | tail -1
```

Beide Aufrufe liefern 200, und jede Anfrage erscheint nur im Log des Containers, dessen Port aufgerufen wurde. Mit `ss -ltn` lässt sich nachweisen, dass beide Ports nur an `127.0.0.1` gebunden sind. Danach werden beide entfernt: `docker rm -f web1 web2`.

**Übung 4.4** – Das Paket wurde in der beschreibbaren Ebene des alten Containers installiert. `docker rm` löscht diese Ebene. Der neue Container entsteht aus dem unveränderten Image und bekommt eine neue, leere beschreibbare Ebene. Dauerhafte Änderungen gehören ins Dockerfile (Kapitel 6).

**Übung 4.5** – Die Anwendung lauscht laut Log auf Port 8080 im Container. Veröffentlicht ist aber der Containerport 80 (`127.0.0.1:8080->80/tcp`). Anfragen an den Hostport 8080 landen auf Port 80, wo niemand lauscht. Diagnoseweg: Status prüfen (läuft), Portzuordnung in `docker ps` lesen, Logs lesen und den Port vergleichen, auf dem die Anwendung lauscht. Korrektur: `-p 127.0.0.1:8080:8080`. Ein typischer Denkfehler ist, nur auf den Hostport zu schauen, weil dort ja 8080 steht.

**Übung 4.6** – `docker container prune` entfernt alle gestoppten Container. Das Risiko ist meist gering, verloren gehen die Container und die Daten in ihrer beschreibbaren Ebene. Ärgerlich wird es, wenn ein angehaltener Container noch gebraucht wird, etwa ein Node eines angehaltenen kind-Clusters (Kapitel 13.8). `docker system prune` entfernt zusätzlich ungenutzte Netzwerke, Images ohne Namen und den Build-Cache. Das kostet vor allem Zeit beim nächsten Build oder Download. `docker system prune --volumes` entfernt außerdem ungenutzte anonyme Volumes. Benannte Volumes bleiben stehen, aber in anonymen Volumes können ebenfalls Daten liegen, etwa die einer Datenbank, die ohne eigenes Volume gestartet wurde. Vor diesem Befehl gehört eine Prüfung mit `docker volume ls`, welche Volumes betroffen sind, und im Zweifel eine Sicherung. Noch gefährlicher ist `docker volume prune --all`, das auch benannte Volumes löscht (Kapitel 7.2).
