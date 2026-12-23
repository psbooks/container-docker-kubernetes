# Übungen zu Kapitel 23: Sicherheit von Containern und Kubernetes

Verweise auf Kapitel, Abschnitte und Abbildungen beziehen sich auf das Buch, Pfade auf die Wurzel des Repositorys. Im Buch stehen davon die Übungen 23.1, 23.4, 23.5. Lösungen: [`LOESUNGEN.md`](LOESUNGEN.md). (V) = Verständnis, (A) = Anwendung, (T) = Analyse und Transfer.

**Übung 23.1 (T)** – Eine Anwendung läuft mit einem privilegierten Container, hat den Docker-Socket eingebunden, trägt ein Passwort im Klartext im Manifest, veröffentlicht ihre Datenbank per LoadBalancer und nutzt den Standard-ServiceAccount, dem jemand Administratorrechte im Cluster gegeben hat. Die Mängel nach Dringlichkeit ordnen und die Reihenfolge begründen. Das Setup liegt zum Lesen unter `uebungen/kap23/uebung-23-1/unsicher.yaml`.

**Übung 23.2 (A)** – Beide Varianten des API-Images mit dem Scan-Skript prüfen und die Befunde vergleichen.

**Übung 23.3 (A)** – Einen Namespace auf den Standard „eingeschränkt“ umstellen, zuerst warnend, dann erzwingend, und alle Verstöße beheben.

**Übung 23.4 (A)** – Eine Rolle anlegen, mit der eine Person im Namespace `todo` Pods und Logs lesen, aber keine Secrets sehen kann, und sie mit `kubectl auth can-i` prüfen.

**Übung 23.5 (A)** – Den Netzwerkverkehr im Namespace `todo` mit NetworkPolicies einschränken und nachweisen, dass die Anwendung funktioniert und die Datenbank aus `uebung` nicht erreichbar ist.

**Übung 23.6 (T)** – Die Aussage bewerten: „Unsere Namespaces trennen die Teams sicher voneinander.“
