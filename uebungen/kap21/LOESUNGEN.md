# Lösungen zu Kapitel 21: Ressourcen, Skalierung und Leistungsgrenzen

Aufgaben: [`AUFGABEN.md`](AUFGABEN.md).

**Übung 21.1** – `kubectl top pods` im Leerlauf und während eines Lasttests mit acht Verbindungen. Mit den Werten aus Abschnitt 21.3: CPU-Request etwa beim Verbrauch unter normaler Last (200m), CPU-Limit großzügig (1), Speicher Request gleich Limit mit deutlichem Puffer über dem Höchstwert (192Mi bei gemessenen bis zu 75 MiB). Gute Antworten begründen jeden Wert und nennen, dass die Werte nach größeren Änderungen neu gemessen werden.

**Übung 21.2** – Der Scheduler rechnet mit der Summe der Requests aller Pods auf dem Node, nicht mit der aktuellen Auslastung. Ist die Summe der Requests nahe an der verfügbaren CPU, passt ein weiterer Request von 500m nicht mehr, auch wenn die Pods gerade wenig tun.

**Übung 21.3** – Rückgabecode 137 mit wiederholten Neustarts: Das Speicherlimit ist zu niedrig. `describe pod` zeigt im letzten Zustand den Code 137, oft mit dem Grund `OOMKilled`. Korrektur: Limit auf Basis einer Messung erhöhen. `Pending` mit `Insufficient cpu`: Der CPU-Request ist größer als der freie Platz auf allen Nodes. Korrektur: Request auf einen gemessenen Wert senken.

**Übung 21.4** – Metrics Server installieren, `todo/k8s/hpa.yaml` anwenden, die Replikazahl aus dem Deployment entfernen. Fehlersimulation einschalten, Lasttest auf `/api/simulation/cpu?ms=200`, `kubectl get hpa -w` beobachten. Die Zahl der Pods steigt nach etwa einer halben Minute. Nach dem Ende der Last sinkt sie frühestens nach fünf Minuten, weil der Autoscaler die höchste Empfehlung der letzten fünf Minuten verwendet.

**Übung 21.5** – Zehn Pods mit dem Standard-Pool von bis zu 100 Verbindungen könnten 1000 Verbindungen öffnen. PostgreSQL nimmt standardmäßig 100 an. Unter Last werden neue Verbindungen abgelehnt, und Anfragen scheitern. Lösungen: Pool je Pod begrenzen, sodass Pods mal Pool unter dem Maximum bleibt, etwa 9 bei zehn Pods. Einen Verbindungs-Pooler vor die Datenbank setzen. `max_connections` erhöhen, wenn die Datenbank genug Speicher hat. Oder weniger Pods, wenn die Datenbank ohnehin der Engpass ist.

**Übung 21.6** – Die Aussage ist nicht übertragbar. Alle Nodes des Lernclusters laufen auf einem Rechner, teilen sich dessen Kerne und melden jeweils dessen volle Kapazität. Netzwerk, Speicher und Datenbank verhalten sich anders als in einer Produktionsumgebung, und Lastspitzen, Datenmengen und Nutzerverhalten sind nicht realistisch. Eine Aussage über Produktion braucht Messungen in einer vergleichbaren Umgebung.
