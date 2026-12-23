# Ablago für das UGREEN App Center

Zu [motom001/dms#181](https://github.com/motom001/dms/issues/181). Aufbau nach dem [UGREEN-Entwicklerportal](https://developer.ugnas.com/de/doc/backend/quick-start/develop-docker-app).

```
project.yaml                        App-Angaben und die eine Frage bei der Installation (Ordner)
rootfs_common/docker-compose.yaml   ein Container, dms-komplett
rootfs_common/icon.png              256 × 256
```

`{{VERSION}}` und `{{APPVERSION}}` ersetzt [`werkzeuge/ugreen-paket.sh`](../werkzeuge/ugreen-paket.sh). Es legt auch die Images je Architektur als tar bei und packt mit `ugcli` von UGREEN. Der Workflow **UGREEN-Pakete** baut die `.upk` für amd64 und arm64, installiert die Compose-Datei probehalber und hängt die Pakete an ein Vorab-Release `ugreen-v<Version>-<Build>`.

## Entscheidungen

- **Ein Container statt zwei.** So braucht niemand ein Datenbank-Passwort einzutragen.
- **Der Ordner kommt vom Benutzer** (`DATEN`). Der Installationsordner einer App gehört UGOS und wird beim Deinstallieren entfernt.
- **Kein `ABLAGO_EINRICHTUNGSCODE: "aus"`,** wie bei Umbrel (motom001/dms#2032): Im Heimnetz fragt Ablago ohnehin nicht nach dem Code.
- **Port 8478** wie bei Umbrel und ZimaOS. Wählbare Ports gibt es bei UGREEN für Docker-Apps nicht.
- **Umgerechnete Versionsnummer:** UGREEN erlaubt in der Mitte höchstens 99. Aus 0.355.1 mit Build 1 wird 0.3.55.0101. Die Version von Ablago steht in der Beschreibung.
- **App-ID `com.personal.motom001.ablago`:** die Form, die UGREEN Privatpersonen vorschreibt. Nach der Aufnahme lässt sie sich nicht mehr ändern. Wer sich als Firma anmeldet, nimmt stattdessen die umgedrehte Domain und ändert das **vor** der ersten Einreichung.

## Prüfliste auf dem NAS

Das NAS muss für Entwickler freigeschaltet sein ([EINREICHEN.md](../EINREICHEN.md)). Die Punkte 1 bis 3 beantwortet die Dokumentation von UGREEN nicht:

1. **Installieren:** Fragt UGOS nach dem Ordner, und liegen danach `files`, `geheim`, `sicherung` und `postgres` darin?
2. **Update:** Paket mit höherer Build-Nummer darüber installieren. Sind alle Daten noch da?
3. **Deinstallieren:** Bleibt der gewählte Ordner stehen?
4. **Einrichten** aus dem Heimnetz: Der Assistent fragt nicht nach einem Code.
5. **Neustart** der App und des NAS: Ablago läuft wieder, die Anmeldung klappt.
6. **Öffnen** aus dem App Center: Ablago erscheint in einem neuen Tab.

Zum Testen einen neuen, leeren Ordner nehmen, nie den einer laufenden Ablage.
