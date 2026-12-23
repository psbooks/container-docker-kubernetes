# Übungen zu Kapitel 20: Health Checks, Graceful Shutdown und Selbstheilung

Verweise auf Kapitel, Abschnitte und Abbildungen beziehen sich auf das Buch, Pfade auf die Wurzel des Repositorys. Im Buch stehen davon die Übungen 20.2, 20.3, 20.4. Lösungen: [`LOESUNGEN.md`](LOESUNGEN.md). (V) = Verständnis, (A) = Anwendung, (T) = Analyse und Transfer.

**Übung 20.1 (V)** – Den folgenden Situationen die passende Probe zuordnen und die Folge eines Fehlschlags nennen: Die Anwendung lädt beim Start zwei Minuten lang Daten. Die Anwendung ist in einer Endlosschleife hängen geblieben. Die Datenbank ist für einige Sekunden nicht erreichbar. Die Anwendung ist kurzzeitig überlastet. Ein Container antwortet nach einem Speicherleck gar nicht mehr.

**Übung 20.2 (T)** – In einer Konfiguration führt jeder Neustart der Datenbank dazu, dass alle API-Pods neu gestartet werden. Die Konfiguration liegt unter `uebungen/kap20/uebung-20-2/`, im Stand dieses Kapitels als geänderte Kopie von `api.yaml` (`kubectl apply -f`), ab Kapitel 24 als Overlay (`kubectl apply -k`). Die Ursache in den Probes finden und korrigieren.

**Übung 20.3 (A)** – Mit der Fehlersimulation eine Startverzögerung von 40 Sekunden einstellen und die Probes so wählen, dass die API ohne Neustartschleife startet. Die gewählten Werte begründen.

**Übung 20.4 (A)** – Mit dem Lasttest-Skript abgebrochene Anfragen bei einem Rollout ohne Probes und preStop-Hook nachweisen und beseitigen. Die Zahlen vorher und nachher dokumentieren.

**Übung 20.5 (T)** – Eine Anwendung hat zwei Endpunkte: Einer braucht die Datenbank, der andere nicht. Begründen, ob ihre Readiness die Datenbank prüfen sollte.

**Übung 20.6 (V)** – Anhand von Abb. 20.3 erklären, warum ein Pod nach SIGTERM noch Anfragen bekommen kann.
