# Übungen zu Kapitel 14: Pods als kleinste Ausführungseinheit

Verweise auf Kapitel, Abschnitte und Abbildungen beziehen sich auf das Buch, Pfade auf die Wurzel des Repositorys. Im Buch stehen davon die Übungen 14.1, 14.2, 14.3. Lösungen: [`LOESUNGEN.md`](LOESUNGEN.md). (V) = Verständnis, (A) = Anwendung, (T) = Analyse und Transfer.

**Übung 14.1 (V)** – Erklären, warum Oberfläche, API und Datenbank der To-do-Anwendung nicht in einen gemeinsamen Pod gehören. Ein Beispiel nennen, bei dem zwei Container in einem Pod sinnvoll sind.

**Übung 14.2 (A)** – Den Pod `laufzeitinfo` einmal ohne und einmal mit `--dauerhaft` starten. Status, Neustarts und Logs beider Pods vergleichen und das Verhalten erklären.

**Übung 14.3 (A)** – Einen Pod mit einem Image-Tag anlegen, den es nicht gibt. Die Ursache mit `describe` und den Ereignissen ermitteln und den Fehler beheben.

**Übung 14.4 (A)** – Den Pod mit Init-Container nachbauen und seine Seite über einen Diagnose-Pod abrufen. Danach einen Fehler in den Befehl des Init-Containers einbauen und mit den Logs nachweisen.

**Übung 14.5 (T)** – Ein Kollege trägt die IP-Adresse eines Datenbank-Pods fest in die Konfiguration seiner Anwendung ein. Bewerten, was nach dem nächsten Ersetzen des Pods passiert, und eine bessere Lösung nennen.

**Übung 14.6 (T)** – Für drei Aufgaben entscheiden, ob ein Init-Container oder ein Job passt, und die Wahl begründen: das Anlegen eines Datenbankschemas, das Herunterladen einer Konfigurationsdatei vor dem Start der Anwendung und das Warten, bis ein anderer Dienst erreichbar ist.
