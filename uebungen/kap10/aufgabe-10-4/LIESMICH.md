# Übung 10.4 – drei Fehler

Start (im Verzeichnis dieser Datei):

    cp .env.example .env
    docker compose up -d --build

Die Anwendung dieser Aufgabe läuft unter http://127.0.0.1:8081, damit die To-do-Anwendung aus `todo/` auf Port 8080 weiterlaufen kann.
Sie startet aber nicht wie erwartet. Fehler finden, beheben und für jeden Fehler Symptom,
entscheidende Logzeile und Korrektur festhalten. Lösung: `uebungen/kap10/LOESUNGEN.md` und Anhang F.

Die Compose-Datei enthält schon Einstellungen aus Kapitel 11 (gemeinsame Schutzeinstellungen
über `x-gehaertet`, schreibgeschütztes Dateisystem, Ressourcengrenzen, Service `backup`).
Mit den drei Fehlern haben diese Einstellungen nichts zu tun.

Aufräumen nach der Übung (die Container starten sonst wegen `restart: unless-stopped` immer wieder):

    docker compose down -v
