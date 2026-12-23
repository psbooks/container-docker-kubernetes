# Lösungen zu Kapitel 15: Deployments, ReplicaSets und Jobs

Aufgaben: [`AUFGABEN.md`](AUFGABEN.md).

**Übung 15.1** – Wird ein Pod gelöscht, legt das ReplicaSet sofort einen neuen an, um wieder drei zu haben. Bekommt ein Pod mit `kubectl label pod <name> app.kubernetes.io/name=anders --overwrite` ein anderes Label, passt er nicht mehr zum Selektor. Das ReplicaSet zählt nur noch zwei und legt einen neuen an. Der umbenannte Pod läuft weiter, gehört aber niemandem mehr und muss von Hand gelöscht werden.

**Übung 15.2** – Mit `kubectl -n uebung get rs -w` sind zwei ReplicaSets zu sehen. Das neue wächst, das alte schrumpft, schrittweise nach `maxSurge` und `maxUnavailable` (Standard je 25 Prozent). Die Logs der neuen Pods zeigen `[1.1.0]`. Mit `maxSurge: 0` und `maxUnavailable: 1` wird erst ein alter Pod beendet, dann ein neuer gestartet. Es laufen nie mehr als drei Pods, zwischendurch aber nur zwei.

**Übung 15.3** – Nach dem Update auf einen fehlenden Tag bleiben neue Pods in `ImagePullBackOff`, die alten laufen weiter, und `rollout status` wartet. `kubectl rollout undo deploy/laufzeitinfo` kehrt zurück. Lief das fehlerhafte Update über die Datei, enthält sie danach noch den falschen Tag und weicht vom Cluster ab, `kubectl diff` zeigt es. Lief es imperativ mit `kubectl set image`, stimmen Datei und Cluster nach dem Rollback wieder überein. Die Datei wird auf den laufenden Stand korrigiert, bis `diff` keinen Unterschied mehr meldet. Die Warnung über die Annotation `last-applied-configuration` beim Rollback ist ein Hinweis darauf, dass Datei und Cluster auseinanderlaufen.

**Übung 15.4** – `kubectl -n uebung scale deploy/laufzeitinfo --replicas=5`, Verteilung mit `kubectl get pods -o wide`. `kubectl drain lernen-worker --ignore-daemonsets --delete-emptydir-data` verdrängt die Pods dieses Nodes, und sie entstehen auf dem anderen Worker neu. Nach `kubectl uncordon lernen-worker` ist der Node wieder planbar, die Pods wandern aber nicht von selbst zurück. Erst neue Pods, etwa beim nächsten Rollout, verteilen sich wieder.

**Übung 15.5** – Der erfolgreiche Job steht auf `Complete`, `COMPLETIONS 1/1`, ein Versuch. Der Job mit `--fehler` startet bis zur Grenze `backoffLimit` neue Pods mit wachsenden Pausen und steht danach auf `Failed`. Die Ereignisse enden mit `BackoffLimitExceeded`. Im Test waren es vier Pods mit Status `Error`, der erste Versuch und drei Wiederholungen nach `backoffLimit: 3`. Sie bleiben für die Diagnose stehen. Die Datei für den zweiten Job liegt unter `uebungen/kap15/loesung-15-5/`.

**Übung 15.6** – Webshop: Deployment, zustandslos und dauerhaft laufend. Nächtliche Bereinigung: CronJob. Programm auf jedem Node: DaemonSet. Datenbank mit einer Instanz: StatefulSet, wegen fester Identität und eigenem Speicher (Kapitel 18). Einmaliger Import: Job.
