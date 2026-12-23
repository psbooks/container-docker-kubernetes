# Übungen zu Kapitel 21: Ressourcen, Skalierung und Leistungsgrenzen

Verweise auf Kapitel, Abschnitte und Abbildungen beziehen sich auf das Buch, Pfade auf die Wurzel des Repositorys. Im Buch stehen davon die Übungen 21.2, 21.3, 21.4. Lösungen: [`LOESUNGEN.md`](LOESUNGEN.md). (V) = Verständnis, (A) = Anwendung, (T) = Analyse und Transfer.

**Übung 21.1 (A)** – Den Verbrauch der API im Leerlauf und unter Last messen und daraus Requests und Limits ableiten. Jeden Wert begründen.

**Übung 21.2 (V)** – Erklären, warum ein Pod mit einem CPU-Request von 500m auf einem Node mit 30 Prozent CPU-Auslastung trotzdem auf `Pending` bleiben kann.

**Übung 21.3 (T)** – Zwei Fehlerbilder untersuchen und die Werte korrigieren: ein Container mit Rückgabecode 137 und wiederholten Neustarts, ein Pod auf `Pending` mit einem Ereignis zur CPU. Beide lassen sich mit den Dateien aus Abschnitt 21.3 unter `uebungen/kap21/` erzeugen.

**Übung 21.4 (A)** – Den Autoscaler für die API einrichten und das Hoch- und Herunterskalieren nachweisen. Die Verzögerung beim Herunterskalieren erklären.

**Übung 21.5 (T)** – Ein Team skaliert die API auf zehn Pods, danach treten Datenbankfehler auf. Die Ursache rechnerisch erklären und zwei Lösungen nennen.

**Übung 21.6 (T)** – Die Aussage bewerten: „Unser Lerncluster schafft 500 Anfragen pro Sekunde, also reicht er für die Produktion.“
