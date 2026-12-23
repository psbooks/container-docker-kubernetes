# Lösungen zu Kapitel 19: Anwendungen von außen erreichbar machen

Aufgaben: [`AUFGABEN.md`](AUFGABEN.md).

**Übung 19.1** – Datenbank kurz ansehen: Port-Forwarding. Öffentliche Webanwendung: Gateway mit HTTPRoute. Dienst nur für andere Anwendungen im Cluster: Service vom Typ ClusterIP. Schneller Test eines einzelnen Pods: Port-Forwarding auf den Pod. Mehrere Anwendungen unter einer Adresse: Gateway mit Host- oder Pfadregeln.

**Übung 19.2** – Port-Forwarding auf `svc/api` und mehrere Aufrufe von `/api/info`: Alle Antworten nennen denselben Rechnernamen. Über die Adresse des Gateways nennen die Antworten beide Pods. Port-Forwarding wählt beim Start einen Pod aus und bleibt bei ihm, Envoy verteilt jede Anfrage.

**Übung 19.3** – Envoy Gateway mit `infrastruktur/envoy-gateway-installieren.sh`, Gateway mit `infrastruktur/gateway.yaml`, Route nach `uebungen/kap19/web-route.yaml`. Die Route zeigt `Accepted=False` mit dem Grund `NotAllowedByListeners`, weil dem Namespace `uebung` das Label fehlt. Nach `kubectl label namespace uebung gateway-zugang=erlaubt` steht sie auf `Accepted=True`. Gelöst wird über den Status, nicht über Ausprobieren.

**Übung 19.4** – Route `todo/k8s/route.yaml`, Label am Namespace `todo`. Nachweis: Aufruf über die Gateway-Adresse liefert Oberfläche und API. `kubectl -n todo get svc` zeigt nur `ClusterIP`. Ein direkter Aufruf der ClusterIP von `api` oder `db` vom eigenen Rechner aus scheitert, ebenso jeder Versuch über die Adressen der Node-Container, da kein NodePort existiert.

**Übung 19.5** – Zertifikat mit `infrastruktur/tls-zertifikat-erzeugen.sh`, Listener `https` am Gateway. Aufruf mit `curl --resolve todo.lernen.test:443:<adresse> https://todo.lernen.test/` scheitert mit Rückgabecode 60. Der Browser warnt aus demselben Grund: Das Zertifikat ist von keiner Stelle ausgestellt, der er vertraut, Aussteller und Inhaber sind identisch. Die Verbindung ist trotzdem verschlüsselt, nur die Identität ist nicht bestätigt.

**Übung 19.6** – Die HTTPRoute aus Abschnitt 19.5 ist die Übersetzung: je Pfadregel ein Eintrag unter `rules` mit `PathPrefix` und `backendRefs`, dazu `parentRefs` statt `ingressClassName`. Vorteile der Gateway API: getrennte Rollen für Einstiegspunkt und Regeln, standardisierte Felder für Funktionen wie Umleitungen und Gewichte statt herstellerspezifischer Annotations, und ein aussagekräftiger Status je Route.

**Übung 19.7** – Risiko: Ingress-NGINX bekommt seit März 2026 keine Sicherheitsupdates mehr. Ein bekannt gewordener Fehler bleibt offen, und der Controller sitzt direkt am Einstieg aus dem Internet. Plan in vier Schritten:

1. Bestandsaufnahme aller Ingress-Ressourcen und genutzten Annotations.
2. Einen Gateway-Controller wählen und parallel installieren.
3. Die Ingress-Regeln in HTTPRoutes übersetzen, mit Werkzeugunterstützung, und parallel über eine zweite Adresse testen.
4. DNS bzw. Load Balancer umschalten, beobachten, danach Ingress-NGINX und die alten Ressourcen entfernen.
