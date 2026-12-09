# Freigabe-Checkliste (Kapitel 25.4)

Vor jedem Release ausfüllen und zum Release-Tag ablegen, etwa in der Beschreibung des Releases.

Release: `<version>`  Datum: `<datum>`  Freigabe durch: `<name>`

| Prüfpunkt | erfüllt? | Nachweis |
|---|---|---|
| Tests grün, einschließlich der Integrationstests | | Lauf von `ci.yaml` |
| Scan ohne kritische Befunde, alle hohen Befunde bewertet | | Lauf von `release.yaml`, Bewertung |
| Manifeste beider Overlays gültig | | kubeconform im CI-Lauf |
| Migration geprüft: abwärtskompatibel, Backup vorgesehen | | Name der Migration, Backup-Datei |
| Änderungen im Changelog beschrieben | | Abschnitt im Changelog |
| Digests dokumentiert | | Ausgabe von `release.yaml` |

Digests:

```text
todo-api        sha256:<digest>
todo-migration  sha256:<digest>
todo-frontend   sha256:<digest>
```

Rollback-Weg (Kapitel 15.5, 25.5): `<vorheriger digest bzw. git revert des Overlay-Commits>`
