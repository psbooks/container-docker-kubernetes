# Übungen zu Kapitel 19: Anwendungen von außen erreichbar machen

Verweise auf Kapitel, Abschnitte und Abbildungen beziehen sich auf das Buch, Pfade auf die Wurzel des Repositorys. Im Buch stehen davon die Übungen 19.1, 19.2, 19.3. Lösungen: [`LOESUNGEN.md`](LOESUNGEN.md). (V) = Verständnis, (A) = Anwendung, (T) = Analyse und Transfer.

**Übung 19.1 (V)** – Den folgenden Situationen jeweils einen passenden Zugriffsweg zuordnen: die Datenbank kurz mit einem Werkzeug ansehen, eine Webanwendung öffentlich anbieten, ein Dienst, den nur andere Anwendungen im Cluster nutzen, ein schneller Test eines einzelnen Pods, mehrere Anwendungen unter einer Adresse.

**Übung 19.2 (A)** – Nachweisen, dass ein Port-Forwarding auf den Service `api` keine Last verteilt, das Gateway dagegen schon.

**Übung 19.3 (A)** – Envoy Gateway installieren, ein Gateway und eine Route für einen Nginx anlegen und eine abgelehnte Route anhand ihres Status zum Laufen bringen.

**Übung 19.4 (A)** – Die To-do-Anwendung über das Gateway veröffentlichen und nachweisen, dass `api` und `db` nicht direkt von außen erreichbar sind.

**Übung 19.5 (A)** – Einen HTTPS-Listener mit einem selbst signierten Zertifikat einrichten und erklären, warum der Browser warnt.

**Übung 19.6 (T)** – Einen Ingress mit zwei Pfadregeln in eine HTTPRoute übersetzen und zwei Vorteile der Gateway API nennen.

**Übung 19.7 (T)** – Ein Team betreibt noch Ingress-NGINX. Das Risiko beschreiben und einen Plan für den Umstieg in vier Schritten skizzieren.
