# Ablago App Store

[Deutsch](README.md) · **English**

App store entries for [Ablago](https://ablago.app) – document filing for home and small businesses. With them you install Ablago on a home server with one click, without Docker or a command line.

> **The user interface of Ablago is available in German and English**; further languages can be added as packages. This README is a translation; if it differs from the German [README.md](README.md), the German version applies.

| System | How to add the Ablago store |
| --- | --- |
| **umbrelOS** | App Store → ⋯ (top right) → *Community App Stores* → `https://github.com/motom001/dms-appstore` |
| **ZimaOS** | App Store → manage sources (*Quellen verwalten* in the German interface) → `https://cdn.jsdelivr.net/gh/motom001/dms-appstore@gh-pages` |
| **CasaOS** | App Store → more apps (*Weitere Apps* in the German interface) → `https://github.com/motom001/dms-appstore/archive/refs/heads/main.zip` |

After that, **Ablago** appears in the app store – the Ablago store is an additional source next to the system's built-in store. Once it is installed, open the app. A setup assistant guides you through the first steps and creates the first administrator. The database is already connected.

> **Set it up right after installing.** Until the administrator has been created, anyone in your home network could do it.

In detail: [How do I get a DMS? → App store](https://help.ablago.app/installieren/aktuell/app-store/) (installation manual, German).

What comes next and how we work is described in the [roadmap](ROADMAP.md) (German).

## More platforms

| Platform | Folder | Status |
| --- | --- | --- |
| **TrueNAS** | `truenas/ablago/` (generated) | **in the catalogue** since 20 Nov 2026: [apps.truenas.com](https://apps.truenas.com/catalog/ablago_community/), community train ([#182](https://github.com/motom001/dms/issues/182)). Renovate brings new versions there; the template here matches the catalogue and is tested with the catalogue's check tool for every release |
| **Unraid** | `unraid/ablago.xml` | one template with built-in database (`dms-komplett`), checked by a probe install on every release; [in Community Applications](https://ca.unraid.net/apps/ablago-059lm3208kskoq) since 17 December 2026. Submission for Community Applications via [ca.unraid.net](https://ca.unraid.net/submit) ([#183](https://github.com/motom001/dms/issues/183)) |
| **UGREEN** | `ugreen/` | Packages (`.upk`) for the App Center, built for every release and checked by a test installation; not submitted yet ([#181](https://github.com/motom001/dms/issues/181)) |
| **Umbrel official** | `offiziell/umbrel/dms/` (generated) | ready for a PR to [getumbrel/umbrel-apps](https://github.com/getumbrel/umbrel-apps) ([#186](https://github.com/motom001/dms/issues/186)) |
| **ZimaOS official** | `Apps/DMS/` | the same file for a PR to [IceWhaleTech/CasaOS-AppStore](https://github.com/IceWhaleTech/CasaOS-AppStore) ([#186](https://github.com/motom001/dms/issues/186)) |

How to submit to the official stores: [EINREICHEN.md](EINREICHEN.md) (German).

Guides without an app store (Synology, QNAP, UGREEN, TrueNAS, Unraid, Docker) are in the installation manual under [How do I get a DMS?](https://help.ablago.app/installieren/aktuell/) (German).

## Layout

| Path | Content |
| --- | --- |
| `vorlagen/` | templates for Umbrel, ZimaOS/CasaOS and TrueNAS – **make changes here** |
| `werkzeuge/erzeugen.py` | fills in version, images (with digest) and pictures |
| `umbrel-app-store.yml`, `motom001-dms/` | Umbrel (generated) |
| `Apps/DMS/`, `store-config.json`, `supported-languages.json` | ZimaOS/CasaOS (Compose generated) |
| `unraid/`, `ca_profile.xml` | Unraid Community Applications (template and repository profile) |
| `einreichen/` | ready texts for submitting to the official stores ([EINREICHEN.md](EINREICHEN.md), German) |
| branch `gh-pages` | built ZimaOS store (v2) |

The workflow **Store aktualisieren** (update store) runs daily and after changes to the templates. It fetches the Ablago version the image tag `:stabil` points to (until it exists: the latest release), resolves the images for amd64 and arm64 to their digest and generates the entries. Then it **installs them as a test**: Umbrel and ZimaOS/CasaOS are started, Ablago is set up via the API, restarted and the sign-in is checked; TrueNAS runs through the catalogue's check tool. Only then does it commit and build the ZimaOS store. It can also be started by hand for a specific version.

Please report bugs and requests in the [Ablago repository](https://github.com/motom001/dms/issues) – in German or English.

## License

[Apache-2.0](LICENSE), see also [NOTICE](NOTICE). Store operators may freely take over and adapt the entries. Whoever redistributes them includes the license and the notices from NOTICE and marks modified files; publishing the source of a modified version is not required. Ablago itself is covered by the license in the [Ablago repository](https://github.com/motom001/dms/blob/main/LICENSE). Anyone opening their first pull request agrees once to our [Contributor License Agreement (CLA)](https://github.com/motom001/dms-grundlagen/blob/main/mitmachen/cla.md); a bot asks for it in the pull request.
