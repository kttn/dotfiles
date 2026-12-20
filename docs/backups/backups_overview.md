---
description: What's backed up, where to, how often, how you hear of a failure, how to get things back.
applies-to: `MACHINE:main` (`MACHINE:backup-server` holds the backups)
---

# Backups

Applies to: `MACHINE:main`. Names: `DOC:docs_conventions`([../docs_conventions.md](../docs_conventions.md)).

## At a glance

One page per backup; this table is built from the pages by `SCRIPT:docs_index(py)`.

<!-- pages:start -->
| What | Kept by | Where to | When | If it fails | Page |
|---|---|---|---|---|---|
| All of home (`~`) | `APP:deja-dup`, started by `SCRIPT:backup_deja-dup(sh)` | `MACHINE:backup-server`, over sftp | nightly 03:30 (`TIMER:backup_deja-dup`) | email; `SCRIPT:report_health(py)` | `DOC:backups_deja-dup`([backups_deja-dup.md](backups_deja-dup.md)) |
| The system (everything but home) | `APP:timeshift` | `MACHINE:main`'s own disk, `FOLDER:/timeshift` | at boot, daily, weekly, monthly | `SCRIPT:report_health(py)` (newest snapshot's age) | `DOC:backups_timeshift`([backups_timeshift.md](backups_timeshift.md)) |
| Every git repo in `ENV:$GIT_CONTROLLED` | `SCRIPT:backup_git(py)` | GitHub, `BRANCH:backup/nightly` in each repo | every 5 minutes if anything changed (`TIMER:snapshot_repos`); pushed hourly at :30 (`TIMER:snapshot_repos_push`) and nightly at 02:00 (`TIMER:backup_git`) | email; `SCRIPT:report_health(py)` | `DOC:backups_git`([backups_git.md](backups_git.md)) |
| The whole disk, bootable | `APP:clonezilla`, by hand | `DRIVE:EXTERNAL:clonezilla-bootable-drive-1` and `-2`, one per night | Monday and Thursday overnight | the log (`ALIAS:back`) | `DOC:backups_clonezilla`([backups_clonezilla.md](backups_clonezilla.md)) |
| `APP:firefox` bookmarks and settings | `SCRIPT:backup_firefox(py)` | `FOLDER:$BACKUPS/firefox` | nightly 00:30 (`TIMER:backup_firefox`) | email | `DOC:backups_firefox`([backups_firefox.md](backups_firefox.md)) |
| Spotify playlists | `SCRIPT:backup_spotify(py)` | `FOLDER:$BACKUPS/spotify` | nightly 00:00 (`TIMER:backup_spotify`) | email | `DOC:backups_spotify`([backups_spotify.md](backups_spotify.md)) |
| What's installed | `SCRIPT:backup_package-lists(sh)` | `FOLDER:$BACKUPS/package-lists` | nightly 01:00 (`TIMER:backup_package-lists`) | email | `DOC:backups_package-lists`([backups_package-lists.md](backups_package-lists.md)) |
| `FOLDER:/etc`, encrypted | `SCRIPT:backup_etc(sh)`, by hand | `FOLDER:$BACKUPS/etc` | when you run it | shown in the terminal | `DOC:backups_etc`([backups_etc.md](backups_etc.md)) |
| The notes and the `APP:keepassxc` file | `SCRIPT:backup_notes-usb(sh)`, by hand | a USB stick you pick | when you run it | shown in the terminal | `DOC:backups_notes-usb`([backups_notes-usb.md](backups_notes-usb.md)) |
| nearly all of home, on each machine | `APP:idrive` | IDrive's cloud | nightly (`MACHINE:main` about 00:00, `MACHINE:backup-server` about 02:00) | not reported yet (TODO); IDrive's own log | `DOC:backups_idrive`([backups_idrive.md](backups_idrive.md)) |
| Things no longer used | you, by hand | `FOLDER:$ARCHIVE` | when something is retired | — | `DOC:backups_archive`([backups_archive.md](backups_archive.md)) |
| `MACHINE:backup-server` itself: its system (Plex's library included) and its home | `APP:timeshift` (system) and `APP:deja-dup` (home), on the t430 | `DRIVE:EXTERNAL:main-backup-drive` (`FOLDER:/media/nserv`) | system weekly (keep 2); home daily | `SCRIPT:check_deja-dup(sh)` on the t430 emails you daily if home's backup is over 36 hours old; popups on `MACHINE:main` when a backup starts, finishes or fails; `SCRIPT:report_health(py)` checks both weekly over SSH | `DOC:backups_backup-server`([backups_backup-server.md](backups_backup-server.md)) |
<!-- pages:end -->

`FOLDER:$BACKUPS` and `FOLDER:$ARCHIVE` are inside home, so `DOC:backups_deja-dup`([backups_deja-dup.md](backups_deja-dup.md)) carries both to `MACHINE:backup-server` too.

## How you hear about a failure

- Every nightly backup is started by a `TIMER:` through `SCRIPT:run-job(sh)` (`PRINCIPLE:jobs-run-from-timers`([docs_principles.md](../docs_principles.md#jobs-run-from-timers))).
- `SCRIPT:run-job(sh)` writes each run to `FILE:$JOB_LOGS/<name>.log`, and emails you only when the run fails (`PRINCIPLE:email-only-on-failure`([docs_principles.md](../docs_principles.md#email-only-on-failure))).
- `SCRIPT:report_health(py)`, emailed Sundays at 10:00, lists the age of each backup and every job that failed that week.
- How the emails are sent, and what to do if none arrive: `DOC:jobs-and-email_email`([../jobs-and-email/jobs-and-email_email.md](../jobs-and-email/jobs-and-email_email.md)).

## How to

**See whether last night's backups ran:** `KEY:Super+t` lists each `TIMER:` with its last run and result; or run `report_health`.

**Run a backup now:** `KEY:Super+t`, pick the `TIMER:`, Ctrl+R; or run its script by name (each page says how).

**Get something back:** each page's "How to".

## Where backups made on `MACHINE:main` go

`FOLDER:$BACKUPS` has one folder per source (`firefox/`, `spotify/`, `package-lists/`, `etc/`, …). A script that saves something makes its own folder there and, if it runs nightly, one dated folder (`YYYY-MM-DD`) per run.
