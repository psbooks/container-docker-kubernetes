# Lösungen zu Kapitel 1: Warum Container?

Aufgaben: [`AUFGABEN.md`](AUFGABEN.md).

**Übung 1.1** – Zuordnung zum Laufzeitmodell aus Abschnitt 1.3:

1. Schicht 5, Betriebssystemfunktionen und Dateisystem. Der Benutzer, unter dem die Anwendung läuft, hat auf dem Server keine Schreibrechte für das Upload-Verzeichnis.
2. Schicht 2, Runtime. Auf den Rechnern sind unterschiedliche Java-Versionen installiert.
3. Schicht 4, Konfiguration. Die Einstellungsdatei mit dem Pfad für die Protokolle fehlt auf dem Server. Wer zusätzlich fehlende Schreibrechte am Zielordner vermutet, landet bei Schicht 5, auch das ist mit Begründung vertretbar.
4. Schicht 3, native Abhängigkeiten. Eine Systembibliothek, die das Programm für JPEG-Dateien nutzt, ist auf dem Server nicht installiert.
5. Schicht 5, Ländereinstellung des Betriebssystems. Der Server verwendet eine englische statt einer deutschen Ländereinstellung.

Bei Fall 4 ist auch Schicht 5 vertretbar, wenn begründet wird, dass die Bibliothek Teil des Betriebssystems ist. Entscheidend ist, dass der Unterschied zwischen den Umgebungen benannt wird.

**Übung 1.2** – Wiederholbar ist ein Vorgang, wenn er bei jeder Ausführung dasselbe Ergebnis liefert. Nachvollziehbar ist er, wenn sich hinterher erklären lässt, wie das Ergebnis zustande kam. Ein Beispiel: Ein Kuchen nach einem Rezept, das jemand im Kopf hat, gelingt dieser Person jedes Mal, ist also wiederholbar. Nachvollziehbar wird er erst, wenn das Rezept aufgeschrieben ist und andere sehen können, welche Zutaten in welcher Menge hineinkommen. Ein Skript ohne Kommentare ist wiederholbar, aber kaum nachvollziehbar. Eine gute Antwort zeigt, dass beides unabhängig voneinander fehlen kann.

**Übung 1.3** – Mögliche Stellen, an denen zwei Server auseinanderlaufen:

- Schritt 1: Ubuntu ohne Versionsangabe. Je nach Zeitpunkt entsteht eine andere Version.
- Schritt 2: „Aktuelles .NET“ ändert sich mit der Zeit.
- Schritt 3: PostgreSQL ohne Version, mit den Standardeinstellungen der jeweiligen Paketquelle.
- Schritt 5 und 7: Das Passwort wird von Hand vergeben und eingetragen. Tippfehler und unterschiedliche Passwörter sind wahrscheinlich, und das Passwort steht im Klartext in einer Datei.
- Schritt 6: Der Inhalt des Netzlaufwerks kann sich zwischen zwei Einrichtungen ändern, eine Version ist nicht angegeben.
- Schritt 8: Die Anwendung läuft im Vordergrund, ohne Dienst, ohne Neustart nach einem Absturz oder nach dem Hochfahren.
- Schritt 9: Welche Ports geöffnet werden, steht nicht da.
- Schritt 10: Die Prüfung ist eine Sichtprüfung ohne festgelegtes Ergebnis.

Vier begründete Stellen genügen. Gute Antworten erkennen, dass die meisten Probleme aus fehlenden Versionsangaben und Handarbeit entstehen.

**Übung 1.4** – Empfehlungen:

1. Schulungsraum: Container oder eine gemeinsame Vorlage für virtuelle Maschinen. Container sind schneller verteilt und starten in Sekunden. Eine VM-Vorlage ist sinnvoll, wenn die Rechner kein Docker haben dürfen.
2. Alte Branchensoftware für einen bestimmten Windows Server: virtuelle Maschine. Die Software braucht ein bestimmtes Betriebssystem, und Container teilen sich den Kernel des Hosts.
3. Webdienst mit häufigen Versionen: Container. Neue Versionen werden als neue Images gebaut und schnell ausgetauscht.

Bewertet wird die Begründung, nicht die Wahl allein. Wer für Fall 1 ein Installationsskript empfiehlt und die Abhängigkeit vom Ausgangszustand der Rechner bedenkt, argumentiert ebenfalls nachvollziehbar.

**Übung 1.5** – Bestehen bleiben die Datenbank, die außerhalb des Containers läuft, die Zugangsdaten für den Server und die Konfiguration je Umgebung. Neu zu klären sind: Wo liegen Daten, die die Anwendung schreibt? Wie erreicht der Container die Datenbank? Welcher Port wird veröffentlicht? Wie kommen Passwörter in den Container, ohne im Image zu landen? Wer baut das Image, und welche Version läuft? Die Zeitzone ist nur gelöst, wenn sie im Image oder in der Konfiguration festgelegt wird.
