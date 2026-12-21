# Sicherheitscheckliste (Kapitel 23.7, angewendet in Kapitel 26.10)

| Bereich | Prüfpunkt | erfüllt? | Nachweis |
|---|---|---|---|
| Images und Versionen | feste Versionen bzw. Digests, keine `latest` | | |
| | vertrauenswürdige, gepflegte Basis-Images | | |
| | Scan ohne kritische offene Befunde, Befunde bewertet | | |
| | regelmäßiger Neubau mit aktueller Basis | | |
| Nutzer und Rechte | Nicht-Root, `allowPrivilegeEscalation: false` | | |
| | alle Capabilities entfernt, Seccomp `RuntimeDefault` | | |
| | schreibgeschütztes Root-Dateisystem | | |
| | Pod-Sicherheitsstandard „eingeschränkt“ erzwungen | | |
| Secrets | nicht im Repository, nicht im Image, nicht im Log | | |
| | Zugriff per RBAC beschränkt | | |
| | Rotation geübt | | |
| | Datenbank: Anwendung ohne Schemarechte | | |
| Netzwerk | nur das Gateway nach außen | | |
| | NetworkPolicies: eingehend verboten, gezielt erlaubt | | |
| | TLS am Gateway | | |
| Cluster-Zugriff | eigene ServiceAccounts, keine unnötigen Tokens | | |
| | Rollen nach geringsten Rechten | | |
| | kubeconfig geschützt | | |
| Ressourcen | Requests und Limits gesetzt | | |
| Updates und Backups | Aktualisierungsprozess festgelegt | | |
| | Backup und getestete Wiederherstellung | | |
| Monitoring und Reaktion | Fehler und Neustarts sichtbar | | |
| | Zuständigkeit für Schwachstellenmeldungen geklärt | | |
