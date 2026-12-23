# Lösungen zu Kapitel 2: Virtualisierung und Containerisierung

Aufgaben: [`AUFGABEN.md`](AUFGABEN.md).

**Übung 2.1** – Der Ausbildungsrechner mit seinem Betriebssystem ist der Host. VirtualBox ist der Hypervisor, und zwar einer vom Typ 2, weil er als Programm auf dem Betriebssystem des Hosts läuft. Jede virtuelle Maschine, die in VirtualBox läuft, ist ein Gast mit eigenem Betriebssystem.

**Übung 2.2** – Bei einer virtuellen Maschine gehören alle sechs Schichten zum Gast, einschließlich Betriebssystem und Kernel. Nur die Hardware und der Hypervisor gehören zum Host. Bei einem Container gehören Programmdateien, Runtime, Bibliotheken und der feste Teil der Konfiguration zum Container. Von Schicht 5 liegen die Dateien der Distribution mit Zeitzone und Ländereinstellung im Container, der Kernel mit Prozessverwaltung und Dateisystemfunktionen gehört zum Host. Netzwerkdienste wie die Datenbank liegen in beiden Fällen außerhalb. Die umgebungsabhängige Konfiguration kommt in beiden Fällen von außen.

**Übung 2.3** – Container nutzen den Kernel des Hosts. Ein Linux-Programm erwartet einen Linux-Kernel mit seinen Systemaufrufen, und den hat Windows nicht. Docker Desktop und WSL 2 starten deshalb eine kleine virtuelle Maschine mit Linux, und die Container laufen darin.

**Übung 2.4** – Mögliche Wahl:

1. Virtuelle Maschine. Die Anwendung braucht Windows, die Server laufen mit Linux.
2. Container. Ein Image mit fester PostgreSQL-Version ist schnell auf jedem Rechner gestartet.
3. Virtuelle Maschinen, oder Container jeweils in getrennten virtuellen Maschinen. Container teilen sich den Kernel, eine strikte Trennung verlangt eine stärkere Grenze.
4. Container. Sie entstehen in Sekunden frisch aus einem Image.

Bei Fall 3 ist auch „Container mit zusätzlichen Schutzmaßnahmen“ vertretbar, wenn die Begründung den gemeinsamen Kernel nennt.

**Übung 2.5** – Zum Beispiel: Die Daten der Raumbuchung gehen mit dem Container verloren, wenn sie nicht ausgelagert werden (Kapitel 7). Der Container muss die Datenbank erreichen und selbst erreichbar sein (Kapitel 8). Zugangsdaten müssen sicher in den Container kommen (Kapitel 17 und 23). Läuft der Testserver mit einer anderen Prozessorarchitektur, passt das Image womöglich nicht (Kapitel 5.5).
