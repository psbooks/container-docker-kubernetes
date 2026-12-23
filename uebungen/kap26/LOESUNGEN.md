# Lösungen zu Kapitel 26: Die To-do-Anwendung auf Kubernetes

Aufgaben: [`AUFGABEN.md`](AUFGABEN.md).

**Übung 26.1** – `bash skripte/cluster-neu-aufbauen.sh` ausführen und die Ausgabe sichern. Zu dokumentieren sind die Dauer je Schritt, der Neustart von cloud-provider-kind als Handgriff und jede weitere Abweichung. Im Test für das Buch dauerte der Lauf 332 Sekunden, und außer dem Neustart von cloud-provider-kind war kein Handgriff nötig. Unter WSL 2 und macOS kommt das Port-Forwarding auf den Proxy des Gateways hinzu, und die Abnahme läuft mit `ADRESSE=127.0.0.1:<port>`. Ein Befund ist alles, was nicht im Repository steht, auch wenn es „nur eine Kleinigkeit“ ist.

**Übung 26.2** – Für jeden Fall ein Diagnoseprotokoll mit Symptom, letzter Änderung, Eingrenzung, Hypothese, Korrektur, Nachweis und Vorbeugung. Die Kernpunkte je Fall:

| Fall | Ursache | Entscheidender Nachweis | Korrektur |
|---|---|---|---|
| 1 | Digest existiert nicht | Ereignisse des neuen Pods: Image nicht ladbar | richtigen Digest eintragen |
| 2 | Tippfehler `tood` im Datenbanknamen | Migration legt `tood` an (Superuser); der neue API-Pod wird nicht bereit, Log `42501: permission denied for table Aufgaben`, die alten Pods bedienen weiter; `\l` zeigt zwei Datenbanken | Namen korrigieren, Datenbank `tood` löschen |
| 3 | falscher Selektor im Service `api` | EndpointSlice leer, Labels der Pods passen nicht | Selektor korrigieren |
| 4 | StatefulSet `db` auf null | kein Pod `db-0`, API-Pods nicht bereit ohne Neustarts | Replikas auf 1 |
| 5 | falsches Passwort des Migrationsbenutzers | Job `Failed`, Log `28P01`; API läuft unverändert weiter, `db-0` startet neu, weil auch die Datenbank das Secret nutzt (Daten und Passwort bleiben) | Passwort im Secret korrigieren, Standardablauf |
| 6 | API hängt (Simulation) | Neustartzähler, `logs --previous` zeigt die Meldung der Simulation | keine, Kubernetes heilt selbst; Simulation ausschalten |
| 7 | Node mit `db-0` gesperrt | `db-0` `Pending`, Ereignis zur Node-Affinität | `kubectl uncordon` |
| 8 | Speicherlimit 24Mi | `OOMKilled`, 137 beim Start | Limit aus Messung |
| 9 | NetworkPolicy zur Datenbank entfernt | nach Neustart der API Readiness-Fehler mit Zeitüberschreitung | Policy über den Standardablauf wiederherstellen |

Bewertet wird vor allem, ob die Ursache nachgewiesen und nicht nur vermutet wurde und ob die Korrektur über das Repository erfolgte.

**Übung 26.3** – Den Patch im Frontend anwenden, vom Hauptordner aus mit `(cd todo && git apply -p0 ../uebungen/kap26/uebung-26-3/prioritaet-oberflaeche.patch)` oder `patch -p0` im Ordner `todo/` (der Patch enthält die Pfade ohne Präfix, ein `git apply` ohne `-p0` findet die Dateien nicht), das Image als `todo-frontend:1.3.0` bauen und laden bzw. per Release veröffentlichen, im Overlay den Tag des Frontends auf 1.3.0 setzen, Standardablauf. Eine Migration ist nicht nötig, API und Schema kennen die Priorität seit 1.2.0. Im Test lief der Rollout unter Last auf `/` mit 4419 Anfragen ohne Fehler. Nach dem Ändern einer Priorität in der Oberfläche liefert `/api/aufgaben/wichtig` die Aufgabe. Die Abnahme bekommt sinnvollerweise eine Prüfung für die neue Funktion.

**Übung 26.4** – Eine mögliche Reihenfolge für 200 Nutzer:

1. **Backup außerhalb des Clusters.** Geringer Aufwand, schützt vor dem schlimmsten Fall, dem endgültigen Verlust aller Daten.
2. **Monitoring und Alarmierung.** Ohne sie fällt jede Störung erst den Nutzern auf, und Ursachen lassen sich nachträglich kaum rekonstruieren.
3. **Verfügbarkeit von Cluster und Datenbank.** Mehrere Rechner bzw. ein verwalteter Cluster und eine verwaltete oder replizierte Datenbank. Höherer Aufwand, schließt aber den Donnerstag aus Kapitel 12.1.

Eine Anmeldung in der Anwendung kann je nach Inhalt der Aufgaben ebenfalls nach vorn gehören. Gute Antworten wägen Risiko und Aufwand gegeneinander ab, statt nur aufzuzählen.

**Übung 26.5** – Ein Entscheidungsdokument hat vier Teile. **Kontext:** Ausgangslage und Anforderungen. **Optionen:** mindestens zwei, mit Vor- und Nachteilen. **Entscheidung:** die gewählte Option mit Begründung. **Folgen:** was sich dadurch ändert, was schwieriger wird, was später erneut geprüft werden muss. Beispiel Migration beim Start der API: einfacher, weil kein eigener Job nötig ist, aber mehrere Pods, die beim Start auf die Sperre der Migration warten, Schemarechte für die API und kein Abbruch vor dem Rollout bei einer gescheiterten Migration. Bewertet wird, ob die Folgen ehrlich benannt sind.

**Übung 26.6** – Wahrscheinlich wurde der Cluster nicht neu gestartet, sondern mit `kind delete cluster` gelöscht und neu erstellt. Dabei verschwinden die Node-Container und mit ihnen der lokale Speicher aller PVs (Kapitel 18.7). Dasselbe bewirkt ein `docker container prune` oder `docker system prune`, während die Node-Container angehalten waren (Kapitel 13.8). Möglich ist auch, dass der PVC `daten-db-0` oder der ganze Namespace gelöscht wurde, was mit dem Löschverhalten `Delete` das PV mitnimmt. Verhindern lässt sich das durch eine Kopie der Sicherung außerhalb des Clusters (Kapitel 18.8), durch Vorsicht bei Löschbefehlen und, in einem echten Cluster, durch Speicher, der nicht an einen Node gebunden ist. Ein Neustart des Rechners allein löscht die Daten nicht: kind-Nodes und Pods laufen danach wieder, und nur cloud-provider-kind muss neu gestartet werden.
