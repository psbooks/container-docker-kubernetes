# Lösungen zu Kapitel 20: Health Checks, Graceful Shutdown und Selbstheilung

Aufgaben: [`AUFGABEN.md`](AUFGABEN.md).

**Übung 20.1** – Zuordnung:

1. Langer Start mit Laden von Daten: Startup-Probe. Scheitert sie bis zum Ende ihres Budgets, wird der Container neu gestartet.
2. Endlosschleife: Liveness-Probe. Folge: Neustart des Containers.
3. Datenbank kurz nicht erreichbar: Readiness-Probe. Folge: Der Pod wird aus dem Verkehr genommen, nicht neu gestartet.
4. Kurz überlastet: Readiness-Probe, mit derselben Folge.
5. Container antwortet gar nicht mehr: Liveness-Probe, Neustart.

**Übung 20.2** – Die Liveness-Probe ruft `/health/ready` auf, das die Datenbank prüft. Fällt die Datenbank aus, scheitert die Liveness bei allen Pods, und alle werden neu gestartet. Korrektur: Liveness auf `/health/live`, das nur den Prozess prüft. Die Datenbankprüfung bleibt in der Readiness. Mit der Konfiguration aus `uebungen/kap20/uebung-20-2/` und der Datenbank auf null Replikas wurden im Test beide API-Pods nach gut einer Minute neu gestartet, die Ereignisse melden `Container api failed liveness probe, will be restarted`. Zurück geht es mit `kubectl -n todo scale statefulset db --replicas=1` und, im Stand von Kapitel 20, `kubectl apply -f todo/k8s/api.yaml`, auf dem Endstand mit `bash todo/k8s/ausrollen.sh`.

**Übung 20.3** – Startup-Probe mit einem Budget über 40 Sekunden, etwa `periodSeconds: 2` und `failureThreshold: 30` für 60 Sekunden, wie im Buch. Liveness und Readiness bleiben unverändert. Ein großzügigeres `initialDelaySeconds` der Liveness würde ebenfalls funktionieren, verzögert aber auch im Normalbetrieb die Erkennung hängender Pods und ist deshalb die schlechtere Lösung.

**Übung 20.4** – Probes und `lifecycle` aus dem Deployment entfernen, Schonfrist auf 30 Sekunden, Lasttest starten und währenddessen `rollout restart`. Im Test: 2955 Anfragen, 50 Fehler. Danach die Einstellungen aus Abschnitt 20.7 wiederherstellen und dasselbe wiederholen: 5982 Anfragen, 0 Fehler. Die eigenen Zahlen weichen ab, die Richtung sollte dieselbe sein.

**Übung 20.5** – Prüft die Readiness die Datenbank, bekommt bei einem Datenbankausfall auch der Endpunkt ohne Datenbank über den Service keine Anfragen mehr. Über das Gateway erreichen sie ihn dann nur noch dank des Panikmodus von Envoy (Abschnitt 20.3). Prüft sie die Datenbank nicht, bekommen Pods auch während eines Ausfalls Anfragen, und der Endpunkt mit Datenbank muss den Fehler selbst sauber melden. Für eine Anwendung, deren wichtiger Teil die Datenbank braucht, spricht viel für die Prüfung. Ist der Endpunkt ohne Datenbank wichtig, etwa eine Statusseite, ist es besser, die Datenbank in der Readiness nicht zu prüfen. Bewertet wird die Abwägung.

**Übung 20.6** – Beim Beenden laufen zwei Dinge gleichzeitig: Der Pod wird in den EndpointSlices als nicht mehr bereit vermerkt, und das kubelet beginnt mit preStop und SIGTERM. Bis Gateway und Nodes von der Änderung erfahren, vergeht etwas Zeit. In dieser Zeit schicken sie noch Anfragen an den Pod. Ohne Wartezeit im preStop-Hook hat der Prozess sich dann schon beendet.
