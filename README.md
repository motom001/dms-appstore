# Ablago App Store

**Deutsch** · [English](README.en.md)

App-Store-Einträge für [Ablago](https://ablago.app) – Dokumentenablage für zu Hause und kleine Betriebe. Damit installierst du Ablago auf einem Heimserver mit einem Klick, ohne Docker oder Kommandozeile.

| System | So fügst du den Ablago-Store hinzu |
| --- | --- |
| **umbrelOS** | App Store → ⋯ (oben rechts) → *Community App Stores* → `https://github.com/motom001/dms-appstore` |
| **ZimaOS** | App Store → *Quellen verwalten* → `https://cdn.jsdelivr.net/gh/motom001/dms-appstore@gh-pages` |
| **CasaOS** | App Store → *Weitere Apps* → `https://github.com/motom001/dms-appstore/archive/refs/heads/main.zip` |

Danach steht **Ablago** im App Store – der Ablago-Store ist eine zusätzliche Quelle neben dem eingebauten Store des Systems. Nach der Installation öffnest du die App. Ein Assistent führt dich durch die ersten Schritte und legt den ersten Administrator an. Die Datenbank ist schon angebunden.

> **Gleich nach der Installation einrichten.** Bis der Administrator angelegt ist, könnte das jeder in deinem Heimnetz tun.

Ausführlich unter [Wie komme ich an ein DMS? → App-Store](https://help.ablago.app/installieren/aktuell/app-store/).

Was als Nächstes kommt und wie wir arbeiten, steht im [Fahrplan](ROADMAP.md).

## Weitere Plattformen

| Plattform | Ordner | Stand |
| --- | --- | --- |
| **TrueNAS** | `truenas/ablago/` (erzeugt) | **im Katalog** seit 20.11.2026: [apps.truenas.com](https://apps.truenas.com/catalog/ablago_community/), Community-Train ([#182](https://github.com/motom001/dms/issues/182)). Neue Versionen bringt dort Renovate; die Vorlage hier entspricht dem Stand im Katalog und wird bei jedem Release mit dem Prüfwerkzeug des Katalogs getestet |
| **Unraid** | `unraid/ablago.xml` | eine Vorlage mit eingebauter Datenbank (`dms-komplett`), bei jedem Release per Probe-Installation geprüft; seit 17.12.2026 [in Community Applications](https://ca.unraid.net/apps/ablago-059lm3208kskoq). Einreichung für Community Applications über [ca.unraid.net](https://ca.unraid.net/submit) ([#183](https://github.com/motom001/dms/issues/183)) |
| **UGREEN** | `ugreen/` | Pakete (`.upk`) für das App Center, bei jedem Release gebaut und per Probe-Installation geprüft; noch nicht eingereicht ([#181](https://github.com/motom001/dms/issues/181)) |
| **Umbrel offiziell** | `offiziell/umbrel/dms/` (erzeugt) | bereit für einen PR an [getumbrel/umbrel-apps](https://github.com/getumbrel/umbrel-apps) ([#186](https://github.com/motom001/dms/issues/186)) |
| **ZimaOS offiziell** | `Apps/DMS/` | dieselbe Datei für einen PR an [IceWhaleTech/CasaOS-AppStore](https://github.com/IceWhaleTech/CasaOS-AppStore) ([#186](https://github.com/motom001/dms/issues/186)) |

Wie die Einreichung in die offiziellen Stores geht, steht in [EINREICHEN.md](EINREICHEN.md).

Anleitungen ohne App-Store (Synology, QNAP, UGREEN, TrueNAS, Unraid, Docker) stehen unter [Wie komme ich an ein DMS?](https://help.ablago.app/installieren/aktuell/).

## Aufbau

| Pfad | Inhalt |
| --- | --- |
| `vorlagen/` | Vorlagen für Umbrel, ZimaOS/CasaOS und TrueNAS – **hier ändern** |
| `werkzeuge/erzeugen.py` | setzt Version, Images (mit Digest) und Bilder ein |
| `umbrel-app-store.yml`, `motom001-dms/` | Umbrel (erzeugt) |
| `Apps/DMS/`, `store-config.json`, `supported-languages.json` | ZimaOS/CasaOS (Compose erzeugt) |
| `unraid/`, `ca_profile.xml` | Unraid Community Applications (Vorlage und Profil des Repositorys) |
| `einreichen/` | fertige Texte für die Einreichung in die offiziellen Stores ([EINREICHEN.md](EINREICHEN.md)) |
| Branch `gh-pages` | gebauter ZimaOS-Store (v2) |

Der Workflow **Store aktualisieren** läuft täglich und nach Änderungen an den Vorlagen. Er holt die Ablago-Version, auf die das Image-Tag `:stabil` zeigt (bis es das gibt: das neueste Release), löst die Images für amd64 und arm64 auf ihren Digest auf und erzeugt die Einträge. Dann **installiert er sie probehalber**: Umbrel und ZimaOS/CasaOS starten, Ablago wird über die API eingerichtet, neu gestartet und die Anmeldung geprüft; TrueNAS läuft durch das Prüfwerkzeug des Katalogs. Erst dann checkt er ein und baut den ZimaOS-Store. Von Hand lässt er sich auch für eine bestimmte Version starten.

Fehler und Wünsche bitte im [Ablago-Repository](https://github.com/motom001/dms/issues) melden.

## Lizenz

[Apache-2.0](LICENSE), siehe auch [NOTICE](NOTICE). Store-Betreiber dürfen die Einträge frei übernehmen und anpassen. Wer sie weitergibt, legt die Lizenz und die Hinweise aus NOTICE bei und kennzeichnet geänderte Dateien; den Quellcode einer veränderten Fassung offenzulegen ist nicht Pflicht. Für Ablago selbst gilt die Lizenz im [Ablago-Repository](https://github.com/motom001/dms/blob/main/LICENSE). Wer zum ersten Mal einen Pull Request einreicht, stimmt einmalig dem [Contributor License Agreement (CLA)](https://github.com/motom001/dms-grundlagen/blob/main/mitmachen/cla.md) zu; ein Bot fragt im Pull Request danach.
