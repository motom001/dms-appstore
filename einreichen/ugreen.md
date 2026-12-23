# UGREEN App Center: submission texts

For the forms in the [Developer Center](https://developer.ugnas.com/de/console/applications). Name, description and links come from [`ugreen/project.yaml`](../ugreen/project.yaml).

## Release notes

The form asks for Simplified Chinese and English by default; add German.

> First release in the UGREEN App Center. What is new in this version: https://github.com/motom001/dms/releases

> Erste Version im UGREEN App Center. Was in dieser Version neu ist: https://github.com/motom001/dms/releases

> 首次在绿联应用中心发布。本版本的更新内容：https://github.com/motom001/dms/releases

## Files and choices

| Field | What to take |
| --- | --- |
| Installation packages | both `.upk` files of the newest pre-release `ugreen-v…` in this repository |
| SBOM (required) | `ablago-bestandteile.cdx.json` from the Ablago release with the same version |
| Self-test cases (required) | the table below, as a file |
| Service site | Germany (European countries and regions); UGREEN offers only sites that match the country of the account |
| Open source | yes; the links come from `ugreen/project.yaml` |

## Main workflow

> 1. Install the app and choose an empty folder for its data.
> 2. Open Ablago from the App Center. It opens in a new browser tab on port 8478.
> 3. The setup assistant asks for a name for the archive and creates the first administrator. In the home network no setup code is needed. The database is built in and already connected.
> 4. Create a folder such as "Car insurance", upload a PDF and find it again with the search.
> 5. Create an encrypted backup under Workbench → Backup.

## Self-test cases

Fill in the results after the test on the NAS (checklist in [`ugreen/README.md`](../ugreen/README.md)).

| Case | Expected | Result |
| --- | --- | --- |
| Install, choose a folder | App starts, data is in the chosen folder | |
| Set up and sign in | Administrator can sign in | |
| Upload a PDF and search for it | Document is found by its text | |
| Restart the app and the NAS | App runs again, data is unchanged | |
| Update to a higher build number | Data is unchanged | |
| Uninstall | The chosen folder stays | |

## Notes for the reviewer

> Ablago is open source (Apache-2.0) and runs only on the user's NAS. It sends no usage data to the developer and opens no connection to the internet without the user's permission. The container needs no privileged mode, no added capabilities, no host network and no Docker socket. It reads and writes only the folder the user chose. Users can export all their data at any time.

Privacy policy: https://ablago.app/en/privacy.html (German: https://ablago.app/datenschutz.html)
