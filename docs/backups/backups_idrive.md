---
description: IDrive's cloud backup of nearly all of home, nightly on both machines; what it covers, what fails, and who holds its key.
order: 10
applies-to: `MACHINE:main`, `MACHINE:backup-server`
what: nearly all of home, on each machine
kept-by: `APP:idrive`
where-to: IDrive's cloud
when: nightly (`MACHINE:main` about 00:00, `MACHINE:backup-server` about 02:00)
if-fails: not reported yet (TODO); IDrive's own log
---

# IDrive

Applies to: `MACHINE:main`, `MACHINE:backup-server`. Names: `DOC:docs_conventions`([../docs_conventions.md](../docs_conventions.md)).

## How it works

- `APP:idrive` backs up nearly all of home on each machine to IDrive's cloud, once a night: `MACHINE:main` at about 00:00, `MACHINE:backup-server` at about 02:00. Its scheduler is the system service `SERVICE:idrivecron`, started at boot by root's crontab (`@reboot`).
- **No continuous backup:** IDrive's "continuous data protection" is off; the nightly run is the backup.
- **The encryption key is IDrive's:** the backups are encrypted, but IDrive holds the key (its default), so IDrive could read them. The secrets are meant to be left out of IDrive (decided 2026-12-15, not done yet: TODO).
- **Popups:** `SCRIPT:notify_t430-backups(sh)` pops up when either machine's `APP:idrive` backup starts and finishes ("t490: IDrive backup done, Success, 00:00–00:09 (Scheduled)"), urgent when the status isn't `Success…` (`DOC:backups_overview`([backups_overview.md](backups_overview.md))).
- **Known failures:** a few files with very long names (4 notes and their copies) fail every night with "file name too long"; everything else succeeds.

## How to

- **Open IDrive's settings and logs:** `ALIAS:idrive` opens the client in `FOLDER:/opt/IDriveForLinux`.
- **Get a file back:** in the client, Restore, or IDrive's website.

## Where things are

| What | Where |
|---|---|
| `APP:idrive`'s client | `FOLDER:/opt/IDriveForLinux` (`ALIAS:idrive` opens it) |
| Its scheduler | `SERVICE:idrivecron`, started by root's crontab |

## When something goes wrong

- **You'd only find out from IDrive itself:** neither the health report nor a job checks IDrive yet (TODO).
- **"file name too long":** shorten those files' names; IDrive can't store them.

## Why it's set up this way

- **Off-site:** every other backup is in the house; IDrive is the copy that survives losing both machines.
- **The backup set left as it is** (Nick, 2026-12-15): nearly all of home.
