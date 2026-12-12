---
description: What's backed up, where to, how often, how you hear of a failure, how to get things back.
applies-to: `MACHINE:main` (`MACHINE:backup-server` holds the backups)
---

# Backups

Applies to: `MACHINE:main`. Names: `DOC:conventions`([../conventions.md](../conventions.md)).

## At a glance

One page per backup; this table is built from the pages by `SCRIPT:docs_index(py)`.

<!-- pages:start -->
| What | Kept by | Where to | When | If it fails | Page |
|---|---|---|---|---|---|
| All of home (`~`) | `APP:deja-dup`, started by `SCRIPT:backup_deja-dup(sh)` | `MACHINE:backup-server`, over sftp | nightly 03:30 (`TIMER:backup_deja-dup`) | email; `SCRIPT:report_health(py)` | `DOC:deja-dup`([deja-dup.md](deja-dup.md)) |
| The system (everything but home) | `APP:timeshift` | `MACHINE:main`'s own disk, `FOLDER:/timeshift` | at boot, daily, weekly, monthly | `SCRIPT:report_health(py)` (newest snapshot's age) | `DOC:timeshift`([timeshift.md](timeshift.md)) |
| Every git repo in `ENV:$GIT_CONTROLLED` | `SCRIPT:backup_git(py)` | GitHub, `BRANCH:backup/nightly` in each repo | nightly 02:00 (`TIMER:backup_git`) | email; `SCRIPT:report_health(py)` | `DOC:backup-git`([backup-git.md](backup-git.md)) |
| The whole disk, bootable | `APP:clonezilla`, by hand | two external SSDs, one per night | Monday and Thursday overnight | the log (`ALIAS:back`) | `DOC:clonezilla`([clonezilla.md](clonezilla.md)) |
| `APP:firefox` bookmarks and settings | `SCRIPT:backup_firefox(py)` | `FOLDER:$BACKUPS/firefox` | nightly 00:30 (`TIMER:backup_firefox`) | email | `DOC:firefox`([firefox.md](firefox.md)) |
| Spotify playlists | `SCRIPT:backup_spotify(py)` | `FOLDER:$BACKUPS/spotify` | nightly 00:00 (`TIMER:backup_spotify`) | email | `DOC:spotify`([spotify.md](spotify.md)) |
| What's installed | `SCRIPT:backup_package-lists(sh)` | `FOLDER:$BACKUPS/package-lists` | nightly 01:00 (`TIMER:backup_package-lists`) | email | `DOC:package-lists`([package-lists.md](package-lists.md)) |
| `FOLDER:/etc`, encrypted | `SCRIPT:backup_etc(sh)`, by hand | `FOLDER:$BACKUPS/etc` | when you run it | shown in the terminal | `DOC:etc`([etc.md](etc.md)) |
| The notes and the `APP:keepassxc` file | `SCRIPT:backup_notes-usb(sh)`, by hand | a USB stick you pick | when you run it | shown in the terminal | `DOC:notes-usb`([notes-usb.md](notes-usb.md)) |
| not checked yet | `APP:idrive` | IDrive's cloud | continuous | not checked yet | `DOC:idrive`([idrive.md](idrive.md)) |
| Things no longer used | you, by hand | `FOLDER:~/archive` | when something is retired | — | `DOC:archive`([archive.md](archive.md)) |
<!-- pages:end -->

`FOLDER:$BACKUPS` and `FOLDER:~/archive` are inside home, so `DOC:deja-dup`([deja-dup.md](deja-dup.md)) carries both to `MACHINE:backup-server` too.

## How you hear about a failure

- Every nightly backup is started by a `TIMER:` through `SCRIPT:run-job(sh)` (`PRINCIPLE:jobs-run-from-timers`([principles.md](../principles.md#jobs-run-from-timers))).
- `SCRIPT:run-job(sh)` writes each run to `FILE:~/.local/state/logs/NAME.log`, and emails you only when the run fails (`PRINCIPLE:email-only-on-failure`([principles.md](../principles.md#email-only-on-failure))).
- `SCRIPT:report_health(py)`, emailed Sundays at 10:00, lists the age of each backup and every job that failed that week.
- How the emails are sent, and what to do if none arrive: `DOC:jobs-and-email` (to come).

## How to

**See whether last night's backups ran:** `KEY:Super+t` lists each `TIMER:` with its last run and result; or run `report_health`.

**Run a backup now:** `KEY:Super+t`, pick the `TIMER:`, Ctrl+R; or run its script by name (each page says how).

**Get something back:** each page's "How to".

## Where backups made on `MACHINE:main` go

`FOLDER:$BACKUPS` has one folder per source (`firefox/`, `spotify/`, `package-lists/`, `etc/`, …). A script that saves something makes its own folder there and, if it runs nightly, one dated folder (`YYYY-MM-DD`) per run.
