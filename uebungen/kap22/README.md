# Fehler-Parcours Kapitel 22

Jeder Fall verändert die laufende To-do-Anwendung im Namespace `todo` so, dass ein typischer Fehler entsteht.
Jeder Fall wird mit dem Diagnoseprotokoll bearbeitet (`vorlagen/diagnoseprotokoll.md`). Lösungen: `uebungen/kap22/LOESUNGEN.md`, im Buch die Fälle 3, 4 und 6 (Anhang F).

Fall starten (aus dem Repository-Hauptordner):

    bash uebungen/kap22/fall-starten.sh <nummer>

Danach diagnostizieren, ohne in die Dateien des Falls zu schauen.
Zurück zum funktionierenden Stand:

    bash uebungen/kap22/zuruecksetzen.sh

| Fall | Sichtbares Symptom |
|---|---|
| 1 | Eine neue API-Version sollte ausgerollt werden – sie kommt nicht an. |
| 2 | Die API-Pods starten immer wieder neu. |
| 3 | Die Oberfläche lädt, aber Aufgaben erscheinen nicht. |
| 4 | Nach Wartungsarbeiten am Cluster ist die Anwendung nicht mehr nutzbar. |
| 5 | Nach einer Anpassung der Ressourcen kommt die neue API-Version nicht hoch. |
| 6 | Die API ist nicht bereit. Die Datenbank läuft angeblich. Das API-Image hat keine Shell. |

Vor Fall 6 das minimierte API-Image bauen und laden (Kapitel 22.4):

    docker build --target api-minimal --build-arg VERSION=1.0.0-dev -t todo-api-minimal:1.0.0-dev todo/backend
    kind load docker-image --name lernen todo-api-minimal:1.0.0-dev

Hinweis: Direkt nach dem Zurücksetzen kann das Gateway einige Sekunden lang 503 liefern,
bis es die neuen Pods kennt. Kurz warten und erneut versuchen.
