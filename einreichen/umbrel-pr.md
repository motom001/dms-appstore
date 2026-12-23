# Umbrel: Pull Request

Repository: https://github.com/getumbrel/umbrel-apps

**Title:** `Add Ablago`

**Body** (their template, filled in):

---

## Type

New app

## App

App ID: `dms`
Upstream project: https://github.com/motom001/dms
Version: <version>

- [x] I am a developer or maintainer of this app

## Summary

Ablago is self-hosted document filing for home and small businesses: folders with their own fields, full-text search with built-in OCR, tasks and reminders, several users with roles, and encrypted backups with restore in the browser. UI in German and English, Apache-2.0.

I develop Ablago. The project started in October 2026 and releases several times a week; once a week a release is promoted to the stable tag (`:stabil`), and this package follows only those. Ablago is in the TrueNAS community catalog (https://apps.truenas.com/catalog/ablago_community/) and has had its own Umbrel community app store since November (https://github.com/motom001/dms-appstore), which a workflow test-installs on every release.

- Images: `ghcr.io/motom001/dms` (multi-arch amd64/arm64, signed with cosign, with provenance) and `postgres:17-alpine`, both pinned with tag and index digest.
- Setup: after install the app opens a browser setup assistant (household name, first administrator). The database connection is preset; no default credentials.
- Data: `data/files` (documents), `data/geheim` (keys), `data/sicherung` (backups), `data/postgres` (database), all under `${APP_DATA_DIR}/data`; `storage.dataRoot: data` is set.
- Database password per install via `derive_entropy` in `exports.sh`.

## Verification

Umbrel testing performed: ← *ausfüllen: was auf welchem Gerät getestet wurde, z. B.* install, setup assistant, upload of a document, restart, update to the next stable version, data kept.

Environment tested:
- [ ] Umbrel device
- [ ] Local umbrelOS test environment
- [ ] Not runtime tested

Architecture tested:
- [ ] amd64
- [ ] arm64

Known lint warnings or caveats: `npm run lint:apps -- dms --check-images` passes. It may warn that the `postgres:17-alpine` tag has moved on since pinning; the pinned digest is intended.

## Notes

- `PROXY_AUTH_ADD: "false"`: every family member signs in with their own Ablago account (roles and permissions), and links in reminder e-mails and the API (`/api/v1`) must open without an Umbrel login, which only the device owner has. Ablago enforces its own login on every route.
- Until the first administrator is created, anyone on the home network could complete the setup; the description says to open the app right after installing. From outside the home network (e.g. Tailscale) setup works without a code only in the first 5 minutes after the app starts; later, restarting the app opens that window again.
- No host access: no Docker socket, no devices, no privileged mode, no extra ports.

Logo and screenshots (demo data):

<img src="https://cdn.jsdelivr.net/gh/motom001/dms-appstore@main/Apps/DMS/icon.png" width="128" alt="Ablago logo">

![Screenshot 1](https://cdn.jsdelivr.net/gh/motom001/dms-appstore@main/Apps/DMS/screenshot-1.png)
![Screenshot 2](https://cdn.jsdelivr.net/gh/motom001/dms-appstore@main/Apps/DMS/screenshot-2.png)
![Screenshot 3](https://cdn.jsdelivr.net/gh/motom001/dms-appstore@main/Apps/DMS/screenshot-3.png)
