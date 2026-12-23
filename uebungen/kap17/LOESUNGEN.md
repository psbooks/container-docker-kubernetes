# Lösungen zu Kapitel 17: Konfiguration und Secrets

Aufgaben: [`AUFGABEN.md`](AUFGABEN.md).

**Übung 17.1** – ConfigMap `begruessung` und Deployment mit `envFrom` nach `uebungen/kap17/`. Nach `kubectl patch` oder einer geänderten Datei mit `apply` zeigt `kubectl exec <pod> -- printenv BEGRUESSUNG` weiterhin den alten Wert, und die Logs ebenso. Erst nach `kubectl rollout restart deploy/laufzeitinfo` melden die neuen Pods den neuen Wert. Umgebungsvariablen werden nur beim Start des Containers gelesen.

**Übung 17.2** – Mit `uebungen/kap17/webseite.yaml`. Nach der Änderung wird die Seite in einer Schleife abgerufen, etwa alle fünf Sekunden über einen Diagnose-Pod, und die Zeit bis zur neuen Fassung festgehalten. In zwei Tests dauerte es 74 und 87 Sekunden. Je nachdem, wann das kubelet den Pod zuletzt abgeglichen hat, sind Werte von wenigen Sekunden bis anderthalb Minuten normal. Nginx liefert die neue Datei sofort aus, sobald sie im Container liegt.

**Übung 17.3** – `kubectl -n uebung create secret generic demo-db --from-env-file=geheim.env`, danach `kubectl -n uebung get secret demo-db -o jsonpath='{.data.DB_PASSWORD}' | base64 -d`. Der Wert erscheint im Klartext. Ein Secret schützt also nicht durch Verschlüsselung, sondern dadurch, dass der Zugriff getrennt geregelt werden kann. Wer es lesen darf, kennt den Wert.

**Übung 17.4** – ConfigMap: Name der Umgebung, Adresse des Mailservers, Stufe der Protokollierung. Secret: Passwort der Datenbank, Schlüssel für die externe Schnittstelle, privater Schlüssel des Zertifikats. Die Adresse des Mailservers ist vertretbar auch im Secret, wenn sie als vertraulich gilt. Ein Zugangspasswort zum Mailserver gehört immer ins Secret.

**Übung 17.5** – ConfigMap `todo-config` als Datei, Secret `todo-db` aus der nicht versionierten `todo/k8s/geheim.env`, Verbindungszeichenfolge über abhängige Umgebungsvariablen (Abschnitt 17.4). Nachweis: `grep -ri password todo/k8s/*.yaml` findet nur Verweise auf das Secret, keine Werte. Weil die Datenbank in diesem Stand noch keinen dauerhaften Speicher hat, beginnt sie nach dem Anwenden leer, und die Migration läuft neu (Abschnitt 17.5). Danach funktioniert die Anwendung wieder, und `git status` zeigt `geheim.env` nicht, weil sie in `.gitignore` steht.

**Übung 17.6** – Ablauf ohne Unterbrechung:

1. In der Datenbank einen zweiten Benutzer mit dem neuen Passwort anlegen und zum Mitglied der bisherigen Rolle machen (Abschnitt 17.6).
2. Das Secret mit Namen und Passwort des neuen Benutzers aktualisieren, etwa mit `kubectl create secret … --dry-run=client -o yaml | kubectl apply -f -`.
3. Die API mit `rollout restart` neu ausrollen. Neue Pods nutzen das neue Passwort, alte arbeiten bis zu ihrem Ende mit dem alten. Die Datenbank wird nicht neu gestartet: Das Image wertet Benutzer und Passwort nur beim ersten Start mit leerem Datenverzeichnis aus, und in diesem Stand ohne dauerhaften Speicher wären nach einem Neustart alle Aufgaben weg.
4. Erst wenn alle Pods umgestellt sind, dem alten Benutzer ein neues, unbekanntes Passwort geben. Löschen lässt er sich nicht, mit ihm hat das Image die Datenbank eingerichtet (Abschnitt 17.6).

Mit nur einem Benutzer, der ein neues Passwort bekommt, gibt es beim Wechsel eine kurze Unterbrechung, und Schritt 4 entfällt.

In umgekehrter Reihenfolge würden neue Pods mit einem Passwort starten, das die Datenbank noch nicht kennt, und könnten sich nicht anmelden.
