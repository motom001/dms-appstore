# Einreichen in die offiziellen Stores

Checkliste für den Maintainer. Die Einträge liegen fertig in diesem Repository; eingereicht wird erst, wenn die Vorlagen das Image-Tag `:stabil` nutzen ([motom001/dms#714](https://github.com/motom001/dms/issues/714)) – die erzeugten Einträge zeigen dann auf die Version, auf die `:stabil` zeigt (mit Digest).

Vor jeder Einreichung:

- [ ] Der Workflow **Store aktualisieren** ist mit der aktuellen stabilen Version grün gelaufen (Probe-Installation Umbrel, ZimaOS/CasaOS, Prüfwerkzeug TrueNAS).
- [ ] Bildschirmfotos und Symbol aus `Apps/DMS/` (dieselben wie im eigenen Store).
- [ ] Beschreibung nach der Schreibregel: „Ablago – Dokumentenablage für zu Hause und kleine Betriebe“, englisch „Ablago – document filing for home and small businesses“.
- [ ] Support-Adresse: `https://github.com/motom001/dms/issues`; Website `https://ablago.app`; Handbuch `https://help.ablago.app`.
- [ ] Den Pull Request bzw. die Einreichung im jeweiligen Issue verlinken.

## umbrelOS – [#186](https://github.com/motom001/dms/issues/186)

Ordner `offiziell/umbrel/dms/` (erzeugt, App-ID `dms`, ohne Store-Präfix, ohne `icon` und `gallery` im Manifest). Der Linter von Umbrel läuft darauf ohne Fehler.

**Umbrel nimmt neue Apps zurzeit meist selbst auf** ([README von umbrel-apps](https://github.com/getumbrel/umbrel-apps#getting-an-app-on-umbrel), Stand 16.12.2026). Entwickler einer App, die schon viele selbst betreiben, dürfen direkt einen PR stellen; junge Apps verweist Umbrel auf einen Community App Store – den haben wir schon. Darum zwei Wege:

- **App-Anfrage** (empfohlen, solange Ablago jung ist): Formular [App request](https://github.com/getumbrel/umbrel-apps/issues/new?template=app-request.yml) mit dem Text aus [`einreichen/umbrel-app-request.md`](einreichen/umbrel-app-request.md). Umbrel paketiert selbst oder bittet um den PR.
- **Pull Request** (wenn Umbrel darum bittet oder Ablago verbreiteter ist):
  1. Fork von [getumbrel/umbrel-apps](https://github.com/getumbrel/umbrel-apps), Ordner `offiziell/umbrel/dms/` als `dms/` hineinkopieren.
  2. Dort `npm ci && npm run lint:apps -- dms --check-images` (eine Warnung, dass das Postgres-Tag weitergezogen ist, ist in Ordnung).
  3. PR „Add Ablago“ mit dem Text aus [`einreichen/umbrel-pr.md`](einreichen/umbrel-pr.md); den Abschnitt *Verification* nach dem eigenen Test ausfüllen.
  4. Danach in `dms/umbrel-app.yml` im Fork `submission:` auf die Adresse des PRs setzen (steht dort als `…/pull/TODO`) und in `werkzeuge/erzeugen.py` hier nachziehen.
  5. Rückfragen im PR beantworten. Umbrel testet selbst und legt Symbol und Bilder an.

Zur Lizenz von umbrelOS (PolyForm Noncommercial) siehe den Kommentar in #186: Kleinbetriebe nicht ohne Hinweis auf umbrelOS schicken.

## ZimaOS / CasaOS – [#186](https://github.com/motom001/dms/issues/186)

Ordner `Apps/DMS/` (Compose mit `x-casaos`, ein Container `dms-komplett`). Der Store nutzt inzwischen das Format v2; unsere Datei passt dazu, der Prüfer des Stores (`validate_compose.py`) meldet keine Fehler und keine Warnungen.

1. Fork von [IceWhaleTech/CasaOS-AppStore](https://github.com/IceWhaleTech/CasaOS-AppStore), Ordner `Apps/DMS/` als **`Apps/Ablago/`** übernehmen (der Ordnername ist frei, die Kennung kommt aus `x-casaos.id`).
2. Dort prüfen: `python3 .github/actions/validate-compose/scripts/validate_compose.py --app-path Ablago --report-json /tmp/bericht.json`. Den Bau des ganzen Stores (`./scripts/build_dist.sh`) übernimmt deren CI im PR.
3. PR „Add Ablago“ mit dem Text aus [`einreichen/zimaos-pr.md`](einreichen/zimaos-pr.md).
4. Rückfragen im PR beantworten. Für neue stabile Versionen stellen wir selbst einen PR (deren Repository hat kein Renovate).

## TrueNAS – [#182](https://github.com/motom001/dms/issues/182)

**Erledigt:** im Katalog seit 20.11.2026 ([truenas/apps#6604](https://github.com/truenas/apps/pull/6604), [apps.truenas.com](https://apps.truenas.com/catalog/ablago_community/)). Ein Maintainer von TrueNAS hat die App beim Merge angepasst: Namen `ablago`, Datensätze `keys` und `backups`, Port 30607, nur Postgres 18, `PORT` und `DMS_DATENWURZEL` gesetzt. `vorlagen/truenas/ablago/` entspricht diesem Stand (bis auf die Platzhalter für Version und Image). Neue Versionen bringt Renovate in truenas/apps, nicht wir. Seit 30.12.2026 nutzt der Katalog das Image `ghcr.io/motom001/ablago`, das nur stabile Versionen trägt ([truenas/apps#7233](https://github.com/truenas/apps/pull/7233), motom001/dms#1480). Größere Änderungen an der App gehen als PR an truenas/apps, danach hier nachziehen.

Ordner `truenas/ablago/` (erzeugt, bei jedem Release mit dem Prüfwerkzeug des Katalogs getestet). So lief die Einreichung:

1. Fork von [truenas/apps](https://github.com/truenas/apps), Ordner als `ix-dev/community/ablago/` übernehmen.
2. Dort `./.github/scripts/ci.py --app ablago --train community --test-file basic-values.yaml` – genau so prüft es auch der Workflow *Store aktualisieren*.
3. Pull Request stellen. Neue Versionen kommen danach über deren Renovate.

## Unraid – [#183](https://github.com/motom001/dms/issues/183)

Vorlage `unraid/ablago.xml` (**Ablago**, Image `ghcr.io/motom001/dms-komplett:stabil`, Datenbank eingebaut). Seit 17.12.2026 in Community Applications. Die beiden alten Vorlagen `dms.xml` und `dms-datenbank.xml` (zwei Container, bis 24.11.2026) sind seit 22.12.2026 entfernt; wer sie installiert hat, behält seinen Container, der Umzug steht im Handbuch (Installation → Unraid). Das Profil des Repositorys steht in `ca_profile.xml`, die Lizenz in `LICENSE` – beides verlangt die Einreichung.

1. Auf einem Unraid-Server testen: Vorlage über die URL aus `TemplateURL` hinzufügen, einrichten, neu starten, Update.
2. Auf [ca.unraid.net/submit](https://ca.unraid.net/submit) mit GitHub anmelden, *New submission*, Adresse `https://github.com/motom001/dms-appstore` eintragen.
3. **Validate** und **Scan** ausführen; Fehler hier melden, dann **Submit**. Den Stand zeigt *My submissions*.
4. Ein Support-Thread im Unraid-Forum ist nicht mehr Pflicht, beschleunigt aber die Prüfung. Wer einen anlegt, trägt dessen Adresse als `<Support>` in `unraid/ablago.xml` ein.

## UGREEN – [#181](https://github.com/motom001/dms/issues/181)

Ordner `ugreen/`, die Pakete baut der Workflow **UGREEN-Pakete** (Vorab-Release `ugreen-v<Version>-<Build>`). Stand 23.12.2026 läuft alles über das [Developer Center](https://developer.ugnas.com/de/console/applications), nicht mehr per E-Mail ([Ablauf](https://developer.ugnas.com/de/flow)). Fragen an `developers_bd@ugreen.com`.

1. Im Developer Center registrieren und die Identität bestätigen (*Verify Now*). Privatperson: Ausweis und Adressnachweis. Privatperson oder Firma lässt sich danach nicht mehr ändern. Dazu kommt eine unterschriebene Verpflichtungserklärung (*Developer Commitment Letter*, Vorlage im Formular; sie öffnet sich als Pop-up). Dauer meist 3 bis 7 Werktage. Name und Kontaktdaten stehen später öffentlich auf der App-Seite.
2. Unter *Device Signature Application* das eigene NAS anmelden: Name des Administrators, Seriennummer, MAC-Adresse der eingebauten Netzwerkkarte 1 (Systemsteuerung → Info).
3. Die Datei als `ugdev.sig` direkt in den persönlichen Ordner dieses Administrators legen, dann App Center → Einstellungen → Einstellungen für die App-Entwicklung → *Autorisieren*.
4. Das Paket (DXP: amd64) über *Manuelle Installation* einspielen und die Prüfliste in [`ugreen/README.md`](ugreen/README.md) durchgehen.
5. Im Developer Center die App anlegen und beide Pakete mit den Texten aus [`einreichen/ugreen.md`](einreichen/ugreen.md) einreichen. Jede neue Version geht wieder durch die Prüfung.

Häufige Gründe für eine Ablehnung laut UGREEN: Abstürze, fehlende oder unpassende Datenschutzerklärung, zu viele Rechte.
