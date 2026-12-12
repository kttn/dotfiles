---
description: The lists of what's installed on `MACHINE:main` (apt, snap, flatpak, pip), the crontab and the timers, every night, for rebuilding the machine.
order: 7
applies-to: `MACHINE:main`
what: What's installed
kept-by: `SCRIPT:backup_package-lists(sh)`
where-to: `FOLDER:$BACKUPS/package-lists`
when: nightly 01:00 (`TIMER:backup_package-lists`)
if-fails: email
---

# Package lists

Applies to: `MACHINE:main`.

## How it works

`TIMER:backup_package-lists` starts `SCRIPT:backup_package-lists(sh)` every night at 01:00. `SCRIPT:backup_package-lists(sh)` saves into `FOLDER:$BACKUPS/package-lists/YYYY-MM-DD`, and copies to `FOLDER:$BACKUPS/package-lists/latest`:

| File | What's in it |
|---|---|
| `apt-manual.txt` | apt packages you installed yourself (`apt-mark showmanual`): what a rebuild installs |
| `dpkg-selections.txt` | every apt package and its state |
| `snap.txt` | snaps |
| `flatpak.txt` | flatpak apps, where from, which branch |
| `pip-user.txt` | Python packages installed for your user |
| `pipx.txt` | pipx apps |
| `crontab.txt` | your crontab |
| `timers.txt` | the systemd user timers |

Every step runs even if one fails; if any step failed, `SCRIPT:backup_package-lists(sh)` exits with an error and `SCRIPT:run-job(sh)` emails you.

## How to

**Back up now:** `backup_package-lists`.

**Reinstall apt packages on a new machine:** `xargs sudo apt install -y < apt-manual.txt` (from the newest folder). The full rebuild: `DOC:install_overview`([../install/install_overview.md](../install/install_overview.md)).

## Where things are

| What | Where |
|---|---|
| `SCRIPT:backup_package-lists(sh)` | `FOLDER:$HOME_SCRIPTS/backups/package-lists` (with its README) |
| The lists | `FOLDER:$BACKUPS/package-lists` |
| Each run's log | `FILE:$JOB_LOGS/backup_package-lists.log` |

## When something goes wrong

- **A failure email:** the email lists each file as "ok" or "FAILED" with the error.

## Why it's set up this way

- **One dated folder per night:** a list from before a change can be compared with today's.
