# ZimaOS: Pull Request

Repository: https://github.com/IceWhaleTech/CasaOS-AppStore

**Title:** `Add Ablago`

**Body:**

---

**New app:** Ablago <version>, folder `Apps/Ablago/`, id `io.github.motom001.dms`.

Ablago is self-hosted document filing for home and small businesses: folders with their own fields, full-text search with built-in OCR, tasks and reminders, several users with roles, and encrypted backups. UI in German and English (title, tagline, description and tips in `en_US` and `de_DE`). Licence Apache-2.0, upstream https://github.com/motom001/dms. I am its developer.

**What changed:** one new folder `Apps/Ablago/` with `docker-compose.yml`, `icon.png`, `icon.svg` and three screenshots. Nothing else.

- One container `ghcr.io/motom001/dms-komplett` (Ablago with PostgreSQL inside, multi-arch amd64/arm64, signed), pinned with version and digest. The database listens inside the container only, without a password and without a port.
- Web UI on port 8478 (container port 3000). No other ports, no privileged mode, no devices, no Docker socket.
- Data in `/DATA/AppData/$AppID/{files,geheim,sicherung,postgres}`.
- First run is a setup assistant in the browser; no default credentials. The `tips.before_install` text asks to finish it right after installing.

**How I validated it:**

- `python3 .github/actions/validate-compose/scripts/validate_compose.py --app-path Ablago`: no errors, no warnings.
- `docker compose config -q` passes.
- The same compose file is our own third-party store (https://github.com/motom001/dms-appstore, v2 build with `IceWhaleTech/build-appstore-action`), test-installed by a workflow on every release.
- Installed from our store on ZimaOS <version>: install, setup, restart, update. ← *vor dem Einreichen ausfüllen oder streichen*

**Updates:** we promote a release to stable about once a week and will open an update PR for those versions.

![Screenshot 1](https://cdn.jsdelivr.net/gh/motom001/dms-appstore@main/Apps/DMS/screenshot-1.png)
