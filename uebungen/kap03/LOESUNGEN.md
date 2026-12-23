# Lösungen zu Kapitel 3: Docker kennenlernen und einrichten

Aufgaben: [`AUFGABEN.md`](AUFGABEN.md).

**Übung 3.1** – Zuordnung:

1. Registry. Sie speichert Images und liefert sie auf Anfrage aus.
2. Image. Es ist eine schreibgeschützte Vorlage.
3. Daemon. Er läuft im Hintergrund und verwaltet alle Container.
4. CLI. Das Kommandozeilenprogramm `docker` nimmt Befehle an und zeigt Ergebnisse.
5. Container. Er hat einen eigenen Zustand und endet mit seinem Hauptprozess.

**Übung 3.2** – Die CLI schickt den Befehl an den Daemon. Der Daemon stellt fest, dass das Image bereits vorhanden ist, und überspringt das Herunterladen. Er legt aus dem Image einen neuen Container mit einer eigenen beschreibbaren Ebene an, startet den Hauptprozess darin, und die Ausgabe erscheint im Terminal. Endet der Prozess, endet der Container. Gegenüber dem Ablauf in Abschnitt 3.6 entfällt nur der Schritt des Herunterladens.

**Übung 3.3** – Die Werte stammen aus `docker version`, `docker info` (Felder `Architecture` und `Kernel Version`) und `docker compose version`. Im Referenzsystem des Buchs sind das Docker Engine 29.10, Compose 5.8 und die Architektur `x86_64`. Abweichende Nebenversionen sind meist unproblematisch. Eine deutlich ältere Hauptversion sollte aktualisiert werden (Anhang A).

**Übung 3.4** – Mit `ubuntu:24.04` zeigt `/etc/os-release` nun Ubuntu statt Alpine, und es stehen andere Programme zur Verfügung. Die Kernel-Version aus `uname -r` bleibt dieselbe wie im Alpine-Container und wie auf dem Host. Der Grund: Ein Container bringt seine eigenen Dateien mit, aber keinen eigenen Kernel.

**Übung 3.5** – Zuordnung und erster Prüfschritt:

1. Daemon, genauer der Zugriff auf seinen Socket. Der Benutzer gehört nicht zur Gruppe `docker`, oder er hat sich nach dem Hinzufügen noch nicht neu angemeldet. Prüfen mit `id`.
2. Registry. Der Name des Images ist falsch geschrieben, `postgress` statt `postgres`. Prüfen: Name und Tag kontrollieren.
3. Daemon. Er läuft nicht. Prüfen mit `systemctl status docker`.
