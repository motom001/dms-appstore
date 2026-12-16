# Umbrel: App request

Form: https://github.com/getumbrel/umbrel-apps/issues/new?template=app-request.yml

**App name**

Ablago

**Link to the app**

https://github.com/motom001/dms

**What would you use it for?**

Filing the paperwork of a household or a small business on the Umbrel at home: contracts, insurance, tax, car, house and medical bills, each in a folder with its own fields, searchable thanks to built-in OCR, with reminders for deadlines and encrypted backups.

**Are you a developer or maintainer of this app?**

Yes

**Anything else we should know?**

I develop Ablago (Apache-2.0). It is already in the TrueNAS community catalog (https://apps.truenas.com/catalog/ablago_community/) and has an Umbrel community app store (https://github.com/motom001/dms-appstore) that is tested on every release.

A ready package for the official store, which passes `npm run lint:apps -- dms --check-images`, is in https://github.com/motom001/dms-appstore/tree/main/offiziell/umbrel/dms. Happy to open the pull request myself or to leave the packaging to you.

Notes for packaging:

- Images are multi-arch (amd64, arm64) on ghcr.io, signed, with provenance. We mark a release as stable (tag `:stabil`) about once a week; please follow those versions rather than every release.
- First run is a browser setup assistant (household name, first admin). The database is connected already.
- Several family members sign in with their own Ablago accounts, so the package sets `PROXY_AUTH_ADD: "false"`: they have no Umbrel login.
