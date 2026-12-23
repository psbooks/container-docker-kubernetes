# Übungen zu Kapitel 5: Images und Registries verstehen

Verweise auf Kapitel, Abschnitte und Abbildungen beziehen sich auf das Buch, Pfade auf die Wurzel des Repositorys. Im Buch stehen davon die Übungen 5.1, 5.3, 5.6. Lösungen: [`LOESUNGEN.md`](LOESUNGEN.md). (V) = Verständnis, (A) = Anwendung, (T) = Analyse und Transfer.

**Übung 5.1 (V)** – Die folgenden Image-Namen in Registry, Namensraum, Repository und Tag zerlegen und fehlende Teile mit den Standardwerten ergänzen:

1. `postgres:18`
2. `nginx`
3. `mcr.microsoft.com/dotnet/sdk:10.0`
4. `ghcr.io/psbooks/laufzeitinfo:1.1.0`
5. `grafana/grafana:12.0.0`

**Übung 5.2 (A)** – Nach den Beispielen aus Abschnitt 5.2 das Image `mcr.microsoft.com/dotnet/aspnet:10.0-alpine` herunterladen, die Ausgabe beobachten und erklären, warum nur ein kleiner Teil neu geladen wird.

**Übung 5.3 (A)** – Tag und Digest eines Images ermitteln, das Image einmal über den Digest starten und erklären, wann welche Angabe sinnvoll ist.

**Übung 5.4 (T)** – Eine Tag-Strategie für die API der To-do-Anwendung entwerfen, die Entwicklung, Test, Produktion und die Rückkehr zu einer älteren Version abdeckt.

**Übung 5.5 (A)** – Die Plattform-Varianten von `laufzeitinfo` bestimmen und die Variante für die jeweils andere Architektur starten. Die Ausgabe oder Fehlermeldung deuten.

**Übung 5.6 (A)** – Eine lokale Registry betreiben, `laufzeitinfo` unter eigenem Namen und Tag dort veröffentlichen, lokal entfernen und aus der Registry wiederherstellen. Nachweisen, dass es dasselbe Image ist.

**Übung 5.7 (T)** – Ein Kollege legt sein Kontopasswort für eine Registry in einem Skript im Repository ab. Das Risiko bewerten und Verbesserungen vorschlagen.
