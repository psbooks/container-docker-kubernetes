# Übungen zu Kapitel 16: Services und interne Kommunikation

Verweise auf Kapitel, Abschnitte und Abbildungen beziehen sich auf das Buch, Pfade auf die Wurzel des Repositorys. Im Buch stehen davon die Übungen 16.1, 16.2, 16.5. Lösungen: [`LOESUNGEN.md`](LOESUNGEN.md). (V) = Verständnis, (A) = Anwendung, (T) = Analyse und Transfer.

**Übung 16.1 (A)** – Das Beispiel aus Abschnitt 16.4 nachbauen. Den Service über seinen Namen, über den Namen mit Namespace und über seine IP-Adresse aufrufen und nachweisen, dass beide Pods antworten.

**Übung 16.2 (A)** – Den Selektor des Services absichtlich falsch schreiben. Das Symptom beschreiben und die Ursache mit der Diagnosetreppe finden.

**Übung 16.3 (V)** – Erklären, warum eine Anwendung, die ihre Datenbank über einen dauerhaft offenen Verbindungspool anspricht, möglicherweise immer beim selben Pod landet.

**Übung 16.4 (A)** – Die To-do-Anwendung nach Abschnitt 16.5 im Cluster starten, per Port-Forwarding aufrufen und Aufgaben anlegen.

**Übung 16.5 (T)** – Den Pod der Datenbank löschen und genau beschreiben, was danach passiert und warum. Welches Provisorium ist die Ursache, und welche Lösung wäre nötig?

**Übung 16.6 (T)** – Einem Kollegen erklären, worin sich ein Service in Compose und ein Service in Kubernetes unterscheiden und warum die To-do-Anwendung trotzdem in beiden mit denselben Namen funktioniert.
