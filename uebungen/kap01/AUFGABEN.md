# Übungen zu Kapitel 1: Warum Container?

Verweise auf Kapitel, Abschnitte und Abbildungen beziehen sich auf das Buch, Pfade auf die Wurzel des Repositorys. Im Buch stehen davon die Übungen 1.1, 1.3. Lösungen: [`LOESUNGEN.md`](LOESUNGEN.md). (V) = Verständnis, (A) = Anwendung, (T) = Analyse und Transfer.

**Übung 1.1 (V)** – Die folgenden Fehlerbeschreibungen je einer Schicht aus dem Modell in Abschnitt 1.3 zuordnen und angeben, welcher Unterschied zwischen den beiden Umgebungen den Fehler auslöst.

1. Eine Anwendung lädt Bilder hoch. Auf dem Entwicklerrechner klappt das, auf dem Server kommt „Zugriff verweigert“.
2. Ein Programm, das auf einem Rechner mit Java 21 entwickelt wurde, startet auf einem Rechner mit Java 17 nicht.
3. Eine Anwendung schreibt auf dem Server keine Protokolldateien. Auf dem Entwicklerrechner stand der Pfad für die Protokolle in einer Einstellungsdatei, die nur dort lag.
4. Ein Programm zum Verkleinern von Fotos meldet auf dem Server, dass eine Systembibliothek zum Lesen von JPEG-Dateien fehlt.
5. Ein Bericht zeigt Beträge auf dem Server als „1,234.50“ statt „1.234,50“.

**Übung 1.2 (V)** – Den Unterschied zwischen Wiederholbarkeit und Nachvollziehbarkeit an einem eigenen Beispiel aus Alltag, Ausbildung oder Beruf erklären.

**Übung 1.3 (T)** – Die folgende Anleitung soll einen Server für eine Webanwendung einrichten. Gesucht sind mindestens vier Stellen, an denen zwei Server, die nach dieser Anleitung eingerichtet werden, auseinanderlaufen können, jeweils mit Begründung.

```text
1. Server mit Ubuntu installieren.
2. Aktuelles .NET installieren.
3. PostgreSQL installieren.
4. Datenbank „shop“ anlegen.
5. Datenbankbenutzer anlegen, Passwort beim Anlegen festlegen.
6. Programmdateien vom Netzlaufwerk nach /opt/shop kopieren.
7. In /opt/shop/appsettings.json das Passwort eintragen.
8. Anwendung mit „dotnet Shop.dll“ starten.
9. Firewall öffnen.
10. Im Browser prüfen, ob die Startseite erscheint.
```

**Übung 1.4 (T)** – Die vier Lösungsansätze aus Abschnitt 1.6 für drei Situationen vergleichen und für jede eine begründete Empfehlung abgeben:

1. Ein Schulungsraum mit 20 Rechnern, auf denen Azubis eine Woche lang dieselbe Übungsanwendung nutzen sollen.
2. Eine zwanzig Jahre alte Branchensoftware, die nur unter einer bestimmten Windows-Server-Version läuft.
3. Ein Webdienst, der mehrmals pro Woche eine neue Version bekommt.

**Übung 1.5 (T)** – Ben verpackt die Raumbuchung in einen Container. Welche Probleme aus seinem Tag bleiben trotzdem bestehen, und welche neuen Fragen muss er klären, bevor die Anwendung auf dem Testserver läuft?
