# Befehlsreferenz

Diese Referenz dient dem schnellen Wiederfinden. Jeder Befehl ist im genannten Hauptkapitel erklärt, hier steht er nur mit seinen wichtigsten Optionen und einem Satz zum Zweck. Platzhalter stehen in spitzen Klammern. Befehle, die Daten löschen können, tragen die Markierung **⚠ Datenverlust**. Kapitelangaben beziehen sich auf das Buch.

Die zehn häufigsten Befehle des Buchs:

| Befehl | Zweck | Kapitel |
|---|---|---|
| `docker run -d --name <n> -p 127.0.0.1:<host>:<container> <image>` | Container im Hintergrund starten | 4.2, 4.6 |
| `docker logs -f <container>` | Ausgabe eines Containers verfolgen | 4.4 |
| `docker compose up -d` | Anwendung mit Compose starten | 9.7 |
| `kubectl get pods -o wide` | Pods mit Node und IP anzeigen | 14.5 |
| `kubectl describe <typ>/<name>` | Details und Ereignisse ansehen | 14.5 |
| `kubectl logs <pod> --previous` | Logs des abgestürzten Containers | 22.3 |
| `kubectl diff -f <datei>` bzw. `-k <ordner>` | Änderungen vor dem Anwenden ansehen | 13.4, 24.2 |
| `kubectl apply -f <datei>` bzw. `-k <ordner>` | gewünschten Zustand anwenden | 13.4, 24.2 |
| `kubectl rollout status deploy/<name>` | auf das Ende eines Rollouts warten | 15.4 |
| `kubectl -n <ns> events --types=Warning` | Warnungen eines Namespaces | 22.2 |

## Docker

### Container

| Befehl | Zweck | Kapitel |
|---|---|---|
| `docker run [--rm] [-d] [--name <n>] [-e K=V] [-p …] [-v …] <image> [befehl]` | Container aus einem Image starten | 4.2 |
| `docker run -it <image> sh` | interaktive Shell in einem neuen Container | 4.2 |
| `docker ps`, `docker ps -a` | laufende bzw. alle Container | 4.3 |
| `docker stop`, `docker start`, `docker restart <container>` | Container anhalten, starten, neu starten | 4.3 |
| `docker rm [-f] <container>` | Container entfernen | 4.3 |
| `docker logs [-f] [--tail <n>] <container>` | Ausgabe eines Containers | 4.4 |
| `docker inspect [-f '<vorlage>'] <container>` | Details im JSON-Format | 4.5 |
| `docker exec -it <container> sh` | Befehl in einem laufenden Container | 4.5 |
| `docker top <container>` | Prozesse im Container | 4.2 |
| `docker port <container>` | veröffentlichte Ports | 4.6 |

### Images

| Befehl | Zweck | Kapitel |
|---|---|---|
| `docker pull <image>:<tag>` | Image herunterladen | 5.2 |
| `docker image ls` | lokale Images | 5.3 |
| `docker image inspect <image>` | Details, Digest, Plattform | 5.3 |
| `docker image history <image>` | Schichten und ihre Herkunft | 5.3 |
| `docker buildx imagetools inspect <image>` | Plattform-Varianten in der Registry | 5.5 |
| `docker tag <quelle> <ziel>` | zusätzlichen Namen vergeben | 5.6 |
| `docker login <registry>`, `docker push <image>` | anmelden, veröffentlichen | 5.6 |
| `docker image rm <image>` | Image entfernen | 5.7 |
| `docker image prune` | Images ohne Namen entfernen | 5.7 |
| `docker save <image> -o <datei>` | Image als Archiv speichern | 23.2 |

### Build

| Befehl | Zweck | Kapitel |
|---|---|---|
| `docker build -t <name>:<tag> [--target <ziel>] <kontext>` | Image bauen | 6.4, 6.7 |
| `docker build --pull …` | Basis-Image vor dem Bau aktualisieren | 11.5, 23.2 |
| `docker build --build-arg K=V …` | Build-Argument übergeben | 6.7, 6.8 |
| `docker buildx build --platform linux/amd64,linux/arm64 …` | für mehrere Plattformen bauen | 6.9 |
| `docker builder prune` | Build-Cache leeren | 6.5 |

### Volumes und Netzwerke

| Befehl | Zweck | Kapitel |
|---|---|---|
| `docker volume create`, `ls`, `inspect <volume>` | Volumes anlegen und ansehen | 7.2 |
| `docker volume rm <volume>` **⚠ Datenverlust** | Volume löschen | 7.2 |
| `docker volume prune [--all]` **⚠ Datenverlust** | ungenutzte anonyme Volumes entfernen, mit `--all` auch benannte | 7.2 |
| `docker network create <netz>`, `ls`, `inspect <netz>` | Netzwerke anlegen und ansehen | 8.2 |

### System

| Befehl | Zweck | Kapitel |
|---|---|---|
| `docker version`, `docker info` | Versionen, Einstellungen des Daemons | 3.4 |
| `docker system df` | Belegung durch Images, Container, Volumes, Cache | 4.8 |
| `docker container prune` **⚠ Datenverlust** | gestoppte Container entfernen, auch die eines angehaltenen kind-Clusters | 4.8, 13.8 |
| `docker system prune` **⚠ Datenverlust** | Container, Netzwerke, Images ohne Namen, Cache | 4.8, 13.8 |
| `docker system prune --volumes` **⚠ Datenverlust** | zusätzlich ungenutzte anonyme Volumes | 4.8 |

## Docker Compose

| Befehl | Zweck | Kapitel |
|---|---|---|
| `docker compose config` | Datei prüfen, zusammengeführt ausgeben | 9.8 |
| `docker compose up -d [--build] [--wait]` | starten, ggf. bauen, ggf. auf Gesundheit warten | 9.7, 11.3 |
| `docker compose ps` | Container des Projekts | 9.7 |
| `docker compose logs [-f] [<dienst>]` | Logs des Projekts | 11.4 |
| `docker compose exec <dienst> <befehl>` | Befehl in einem laufenden Container | 9.7, 10.9 |
| `docker compose run --rm <dienst>` | einmaliger Container eines Dienstes | 11.2, 11.5 |
| `docker compose build`, `pull` | Images bauen bzw. laden | 10.3, 11.5 |
| `docker compose stop` | anhalten, alles bleibt | 9.7 |
| `docker compose down` | Container und Netzwerk entfernen, Volumes bleiben | 9.7 |
| `docker compose down -v` **⚠ Datenverlust** | zusätzlich Volumes löschen | 9.7 |
| `docker compose watch` | Entwicklungsmodus mit Synchronisierung | 11.1, 11.2 |
| `docker compose --profile <profil> …` | Dienste eines Profils einbeziehen | 11.2 |
| `docker compose -f <datei> …` | nur die genannten Dateien laden, etwa ohne Override-Datei | 11.2 |

## kubectl – Grundlagen

| Befehl | Zweck | Kapitel |
|---|---|---|
| `kubectl config get-contexts`, `current-context` | Cluster-Zugänge ansehen | 13.7 |
| `kubectl config use-context <context>` | Cluster wechseln | 13.7 |
| `kubectl config set-context --current --namespace=<ns>` | Standard-Namespace setzen | 13.7 |
| `kubectl get <typ> [-n <ns>] [-A] [-o wide\|yaml\|jsonpath=…]` | Ressourcen auflisten | 13.7 |
| `kubectl get <typ> -l <schlüssel>=<wert>` | nach Label auswählen | 13.6 |
| `kubectl get <typ> --show-labels`, `-L <schlüssel>` | Labels anzeigen | 13.6 |
| `kubectl describe <typ>/<name>` | Details mit Ereignissen | 14.5 |
| `kubectl explain <typ>.<feld>` | Felder eines Manifests nachschlagen | 13.9 |
| `kubectl diff -f <datei>` | Unterschied zum Cluster | 13.4 |
| `kubectl apply -f <datei>` | anlegen oder ändern | 13.4 |
| `kubectl apply … --dry-run=server` | vom Cluster prüfen lassen, ohne zu ändern | 24.2 |
| `kubectl delete <typ>/<name>` **⚠ Datenverlust** | Ressource löschen, bei PVC oder Namespace samt Daten | 13.4, 18.2 |
| `kubectl delete -f <datei>` **⚠ Datenverlust** | alles aus einer Datei löschen | 13.4, 18.2 |
| `kubectl label <typ>/<name> <k>=<v> [--overwrite]` | Label setzen | 15.3, 19.4 |
| `kubectl create secret generic <n> --from-env-file=<datei>` | Secret aus Datei | 17.3 |
| `kubectl create … --dry-run=client -o yaml \| kubectl apply -f -` | erzeugen und anwenden, auch zum Aktualisieren | 17.6 |

Beim Löschen mehrerer Ressourcen verschiedener Typen gilt die Schreibweise `typ/name`: `kubectl delete deployment/db job/migration`. Ohne Schrägstrich deutet kubectl alle weiteren Wörter als Namen des ersten Typs (Kapitel 18.6).

## kubectl – Workloads

| Befehl | Zweck | Kapitel |
|---|---|---|
| `kubectl rollout status deploy/<n>` | auf das Ende eines Rollouts warten | 15.4 |
| `kubectl rollout history deploy/<n>` | Revisionen | 15.5 |
| `kubectl rollout undo deploy/<n> [--to-revision=<r>]` | zurückrollen | 15.5 |
| `kubectl rollout restart deploy/<n>` | alle Pods kontrolliert ersetzen | 17.2 |
| `kubectl scale deploy/<n> --replicas=<z>` | Replikazahl ändern | 15.6 |
| `kubectl set env deploy/<n> K=V` bzw. `K-` | Umgebungsvariable setzen bzw. entfernen | 20.1 |
| `kubectl wait --for=condition=complete job/<n> --timeout=<t>` | auf erfolgreichen Job warten | 18.6 |
| `kubectl wait --for=condition=failed job/<n>` | auf gescheiterten Job warten | 18.6 |
| `kubectl wait --for=condition=Ready pod/<n>` | auf bereiten Pod warten | 14.4, 18.3 |
| `kubectl wait --for=delete pod -l <selektor>` | warten, bis Pods verschwunden sind | 16.4 |
| `kubectl create job <n> --from=cronjob/<cronjob>` | CronJob sofort auslösen | 18.8 |
| `kubectl cordon`, `uncordon <node>` | Node sperren bzw. freigeben | 15.6, 18.7 |
| `kubectl drain <node> --ignore-daemonsets` | Node leeren | 15.6 |
| `kubectl delete pod <n>` | Pod löschen, ein Controller ersetzt ihn | 13.5, 15.3 |

## kubectl – Diagnose

| Befehl | Zweck | Kapitel |
|---|---|---|
| `kubectl logs <pod> [-c <container>] [--tail=<n>] [--since=<dauer>] [-f]` | Logs | 14.5, 22.3 |
| `kubectl logs <pod> --previous` | Logs des vorherigen Containers | 22.3 |
| `kubectl logs -l <selektor> --prefix` | Logs mehrerer Pods | 22.3 |
| `kubectl logs job/<n>` | Logs eines Jobs | 18.6 |
| `kubectl get events --sort-by=.lastTimestamp` | Ereignisse nach Zeit | 22.2 |
| `kubectl events --types=Warning` | Warnungen | 22.2 |
| `kubectl exec -it <pod> [-c <container>] -- sh` | Shell in einem Container | 14.5 |
| `kubectl exec -i <pod> -- <befehl> < <datei>` | Datei an einen Befehl im Container übergeben | 18.8 |
| `kubectl cp <pod>:<pfad> <ziel>` | Datei aus einem Pod kopieren | 18.8 |
| `kubectl debug <pod> --image=<image> --target=<container> -c <name> -- <befehl>` | ephemeren Container anhängen | 22.4 |
| `kubectl wait pod/<pod> --for=jsonpath='{.status.ephemeralContainerStatuses[?(@.name=="<name>")].state.running}'` | warten, bis der ephemere Container läuft | 22.4 |
| `kubectl debug … --profile=restricted --custom=<datei>` | ephemerer Container unter einem Pod-Sicherheitsstandard | 23.6 |
| `kubectl debug <pod> --copy-to=<neu> --container=<c> --image=<image> -- <befehl>` | Kopie eines Pods zur Untersuchung | 22.4 |
| `kubectl run <n> --rm -it --image=<image> --restart=Never -- sh` | kurzlebiger Diagnose-Pod | 14.5 |
| `kubectl port-forward svc/<n> <lokal>:<ziel>` | Port eines Services auf den Rechner holen | 16.4, 19.2 |
| `kubectl get endpointslices -l kubernetes.io/service-name=<svc>` | Endpunkte eines Services | 16.4 |
| `kubectl top nodes`, `kubectl top pods` | aktueller Verbrauch | 21.1 |
| `kubectl auth can-i <aktion> <typ> [--as <person>]` | Rechte prüfen | 23.5 |

## kind

| Befehl | Zweck | Kapitel |
|---|---|---|
| `kind create cluster --config kind/lernen.yaml` | Cluster erstellen | 13.8 |
| `kind get clusters` | vorhandene Cluster | 13.8 |
| `kind delete cluster --name lernen` **⚠ Datenverlust** | Cluster löschen | 13.8 |
| `kind load docker-image <image> --name lernen` | lokales Image in die Nodes laden | 14.3 |

## Helm

| Befehl | Zweck | Kapitel |
|---|---|---|
| `helm install <release> <chart> -n <ns> [--set k=v] [-f werte.yaml]` | installieren | 24.7 |
| `helm upgrade --install <release> <chart> --version <v> …` | installieren oder aktualisieren | 19.4, 24.8 |
| `helm list -n <ns>` | Releases | 24.7 |
| `helm history <release> -n <ns>` | Revisionen | 24.7 |
| `helm rollback <release> <revision> -n <ns>` | zurückrollen | 24.7 |
| `helm uninstall <release> -n <ns>` | Release mit allen Ressourcen entfernen | 24.7 |
| `helm template <release> <chart> …` | lokal rendern | 24.6, 24.8 |
| `helm lint <chart>` | Chart prüfen | 24.6 |
| `helm get values <release> -n <ns>` | eigene Werte eines Releases | 24.8 |
| `helm create <name>` | Gerüst für ein neues Chart | 24.5 |

## Kustomize

| Befehl | Zweck | Kapitel |
|---|---|---|
| `kubectl kustomize <ordner>` | gerendertes YAML ausgeben | 24.2 |
| `kubectl diff -k <ordner>`, `kubectl apply -k <ordner>` | vergleichen, anwenden | 24.2 |
| `kubectl apply -k <ordner> -l '<selektor>'` | nur einen Teil anwenden | 24.3 |
| `kustomize edit set image <name>=<neuer-name>[:<tag>\|@<digest>]` | Image im Overlay setzen | 25.5 |
| `kustomize edit set namesuffix -- -<suffix>` | Namens-Suffix setzen | 24.3 |

## Skripte im Repository

| Skript | Zweck | Kapitel |
|---|---|---|
| `skripte/umgebung-einrichten-linux.sh` | Docker, kubectl, kind, Helm installieren | Anhang A |
| `skripte/pruefe-umgebung.sh` | Arbeitsumgebung prüfen | Anhang A.17 |
| `skripte/lasttest.sh <url> [dauer] [parallel]` | Last erzeugen, Fehler und Antwortzeiten zählen | 20.7 |
| `skripte/scannen.sh <image>` | Schwachstellen-Scan | 23.2 |
| `skripte/cluster-neu-aufbauen.sh` **⚠ Datenverlust** | Test auf der grünen Wiese | 26.5 |
| `todo/k8s/ausrollen.sh [overlay]` | Standardablauf | 24.3 |
| `todo/k8s/abnahme.sh [overlay]` | Abnahme nach dem Ausrollen, ohne erreichbare Gateway-Adresse mit `ADRESSE=<adresse:port>` | 26.3 |
| `todo/k8s/backup-holen.sh [ziel]` | neueste Sicherung auf den Rechner kopieren | 18.8, 26.9 |
| `todo/k8s/wiederherstellen.sh <datei>` **⚠ Datenverlust** | Sicherung einspielen | 26.9 |
