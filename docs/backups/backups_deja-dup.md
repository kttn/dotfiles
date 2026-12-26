---
description: Backs up all of home on `MACHINE:main` to `MACHINE:backup-server` every night.
order: 1
applies-to: `MACHINE:main`
what: All of home (`~`)
kept-by: `APP:deja-dup`, started by `SCRIPT:backup_deja-dup(sh)`
where-to: `MACHINE:backup-server`, over sftp
when: nightly 03:30 (`TIMER:backup_deja-dup`)
if-fails: email; `SCRIPT:report_health(py)`
---

# Déjà Dup: home

Applies to: `MACHINE:main`.

## How it works

`APP:deja-dup` backs up all of home on `MACHINE:main` to a folder on `MACHINE:backup-server`: its exclude list is empty, so the Trash and Downloads are included too (`APP:deja-dup`'s default would leave those out); `APP:deja-dup` skips caches by itself. Each backup saves only what changed since the one before (incremental). The backups are not encrypted (TODO: encrypt).

**When:** `TIMER:backup_deja-dup` starts `SCRIPT:backup_deja-dup(sh)` every night at 03:30, through `SCRIPT:run-job(sh)`. `APP:deja-dup`'s own "automatic backup" setting is off, so `TIMER:backup_deja-dup` is the only thing that starts the nightly backup.

**What `SCRIPT:backup_deja-dup(sh)` does, in order:**
1. Checks that you're logged in. `APP:deja-dup` runs inside your desktop session, so `APP:deja-dup` needs you logged in; a locked or dark screen is fine. If you aren't logged in, `SCRIPT:backup_deja-dup(sh)` stops, with "no logged-in session", and exits with an error.
2. Reads the time of `APP:deja-dup`'s last backup (the setting `last-backup`).
3. Starts `APP:deja-dup`'s normal backup and waits until `APP:deja-dup` has finished (at most 6 hours).
4. Reads the time of `APP:deja-dup`'s last backup again. If that time is newer than in step 2, the backup succeeded and `SCRIPT:backup_deja-dup(sh)` exits without an error. If the time is unchanged, `APP:deja-dup` did not complete a backup, and `SCRIPT:backup_deja-dup(sh)` exits with an error.

When `SCRIPT:backup_deja-dup(sh)` exits with an error, `SCRIPT:run-job(sh)` emails you (`PRINCIPLE:email-only-on-failure`([docs_principles.md](../docs_principles.md#email-only-on-failure))).

**Missed nights:** if you aren't logged in at 03:30, the 03:30 run fails (and emails you). When you next log in, sway starts `SCRIPT:backup_deja-dup(sh) --if-missed` through `SCRIPT:run-job(sh)`. After 2 minutes, `SCRIPT:backup_deja-dup(sh) --if-missed` compares the time of `APP:deja-dup`'s last backup with the last 03:30: if there's been no backup since the last 03:30, `SCRIPT:backup_deja-dup(sh)` backs up at once, as above; otherwise `SCRIPT:backup_deja-dup(sh)` does nothing. Between 03:00 and 03:30 `SCRIPT:backup_deja-dup(sh) --if-missed` does nothing either, since the 03:30 run is about to start.

**Popups:** `SCRIPT:notify_t430-backups(sh)` pops up "t490: Déjà Dup backup started", "done, finished HH:MM, took N min", or an urgent "didn't finish" (`DOC:backups_overview`([backups_overview.md](backups_overview.md))). `APP:deja-dup`'s own vague "Starting scheduled backup" popup is hidden by this rule in `FILE:~/.config/mako/config`: `[summary="Starting scheduled backup"]` then `invisible=1`. `APP:deja-dup`'s other popups ("Backup completed", a question, an error) still show.

**Set in `APP:deja-dup`'s own window:** which folders are backed up and which are left out, the destination folder on `MACHINE:backup-server`, and restoring. The time of the nightly backup is set only in `TIMER:backup_deja-dup`.

## How to

**Get a file back:** open `APP:deja-dup` (`KEY:Super+d`, type "Backups") → Restore, pick the date, then the files.

**Back up now:** run `backup_deja-dup` in a terminal, or `KEY:Super+t`, pick `TIMER:backup_deja-dup`, Ctrl+R.

**See past backups:** `APP:deja-dup`'s window, Restore, lists every date.

## Where things are

| What | Where |
|---|---|
| `SCRIPT:backup_deja-dup(sh)` | `FOLDER:$HOME_SCRIPTS/backups/deja-dup` (with its README) |
| `TIMER:backup_deja-dup` | `FOLDER:$HOME_SCRIPTS/jobs/timers` |
| Each run's log | `FILE:$JOB_LOGS/backup_deja-dup.log` |
| `APP:deja-dup`'s settings | `APP:deja-dup`'s window; or `gsettings list-recursively org.gnome.DejaDup` |
| `APP:deja-dup`'s record of past backups | `FOLDER:~/.cache/deja-dup` |
| `APP:deja-dup`'s own messages | `journalctl --user -t deja-dup` |
| The catch-up line | `FILE:~/.config/sway/config` (`exec login-only run-job backup_deja-dup --if-missed`) |

## When something goes wrong

- **Email: "no logged-in session":** you were logged out at 03:30. The backup runs by itself 2 minutes after you next log in; to back up straight away, run `backup_deja-dup`.
- **Email: "ended without recording a new backup":** `APP:deja-dup` started but didn't complete a backup; most often `MACHINE:backup-server` was off or unreachable. Its messages: `journalctl --user -t deja-dup`. Or open `APP:deja-dup` and press "Back Up Now" to see the error on screen.
- **Email: "still running after 6 hours":** `APP:deja-dup` may be stuck; open `APP:deja-dup`'s window to see.

## Why it's set up this way

- **Started by a timer, not by `APP:deja-dup`'s own schedule** (2026-12-11): `APP:deja-dup`'s own schedule ran about a day after the last backup rather than at a set time, and when a backup failed it told no one (no backup from 2026-11-06 to 2026-12-09 went unnoticed). `TIMER:backup_deja-dup` runs at the same time every night, and a failed night sends an email (`PRINCIPLE:jobs-run-from-timers`([docs_principles.md](../docs_principles.md#jobs-run-from-timers))).
