# Übungen zu Kapitel 22: Beobachten, Diagnostizieren und Fehler beheben

Verweise auf Kapitel, Abschnitte und Abbildungen beziehen sich auf das Buch, Pfade auf die Wurzel des Repositorys. Im Buch stehen davon die Übungen 22.3, 22.4, 22.6. Lösungen: [`LOESUNGEN.md`](LOESUNGEN.md). (V) = Verständnis, (A) = Anwendung, (T) = Analyse und Transfer.

Im Repository liegt unter `uebungen/kap22/` ein Parcours aus sechs Störungen. Jeder Fall verändert die laufende To-do-Anwendung im Namespace `todo` so, dass ein typischer Fehler entsteht. Gestartet wird ein Fall mit

```bash
bash uebungen/kap22/fall-starten.sh <nummer>
```

und zurückgesetzt mit

```bash
bash uebungen/kap22/zuruecksetzen.sh
```

Die Dateien eines Falls verraten die Lösung, deshalb wird ohne Blick hinein diagnostiziert. Jeder Fall wird mit dem Diagnoseprotokoll bearbeitet. Direkt nach dem Zurücksetzen kann das Gateway einige Sekunden lang 503 liefern, bis es die neuen Pods kennt.

Der Parcours setzt auf dem Stand von Kapitel 21 auf. Kapitel 24 bringt eine Variante für den Endstand mit Kustomize.

**Übung 22.1 (T)** – Fall 1: Eine neue Version der API sollte ausgerollt werden, sie kommt aber nicht an. Die alte läuft weiter.

**Übung 22.2 (T)** – Fall 2: Die API-Pods der neuen Version starten immer wieder neu, die alten bedienen weiter.

**Übung 22.3 (T)** – Fall 3: Die Oberfläche lädt, aber Aufgaben erscheinen nicht. `/api` liefert 500, `/` liefert 200.

**Übung 22.4 (T)** – Fall 4: Nach Wartungsarbeiten am Cluster ist die Anwendung nicht mehr nutzbar.

**Übung 22.5 (T)** – Fall 5: Nach einer Anpassung der Ressourcen kommt die neue Version der API nicht hoch.

**Übung 22.6 (A)** – Fall 6: Die API ist nicht bereit, die Datenbank läuft angeblich. Das Image der API hat keine Shell. Vorher das Image `todo-api-minimal:1.0.0-dev` bauen und laden (Abschnitt 22.4). Die Ursache mit einem ephemeren Container finden.

**Übung 22.7 (V)** – Erklären, warum „Pod löschen, dann geht es wieder“ keine Fehlerbehebung ist.
