---
description: What `MACHINE:backup-server` (the t430) holds, and how the t430 itself is backed up.
order: 12
applies-to: `MACHINE:backup-server`
what: `MACHINE:backup-server` itself: its system (Plex's library included) and its home
kept-by: `APP:timeshift` (system) and `APP:deja-dup` (home), on the t430
where-to: `DRIVE:EXTERNAL:main-backup-drive` (`FOLDER:/media/nserv`)
when: system weekly (keep 2); home daily
if-fails: `SCRIPT:check_deja-dup(sh)` on the t430 emails you daily if home's backup is over 36 hours old; `SCRIPT:report_health(py)` checks both weekly over SSH
---

# The backup server (the t430)

Applies to: `MACHINE:backup-server`. Names: `DOC:docs_conventions`([../docs_conventions.md](../docs_conventions.md)).

## How it works

**What the t430 holds for other machines**, on `DRIVE:EXTERNAL:main-backup-drive` (4 TB, USB, `FOLDER:/media/nserv`, ext4):

| Folder | What | Kept by |
|---|---|---|
| `FOLDER:n-t490/deja-dup-home-new-3` | `MACHINE:main`'s nightly home backups, since 2026-05-24 | `DOC:backups_deja-dup`([backups_deja-dup.md](backups_deja-dup.md)) |
| `FOLDER:n-t490/deja-dup-home-new-2` | the older chain, up to 2025-08-25; kept (Nick, Q133 6) | nothing new is added |
| `FOLDER:2025-10-24-19-52-restore-of-other-stuff` | a 2024 restore, 133 MB | — |
| `FOLDER:clonezilla_images` | the Clonezilla live ISO only (the images of `MACHINE:main` are on the external SSDs: `DOC:backups_clonezilla`([backups_clonezilla.md](backups_clonezilla.md))) | — |

**How the t430 itself is backed up** (set up 2026-12-14, Q137):

| What | How | Where |
|---|---|---|
| The system, everything but home, **Plex's library included** (`FOLDER:/var/lib/plexmediaserver`, which `nserv` can't read, so `APP:deja-dup` can't copy it) | `APP:timeshift`, weekly, keep 2; checked hourly by `FILE:/etc/cron.d/timeshift-hourly` | `FOLDER:/media/nserv/timeshift` |
| `nserv`'s home (about 79 GB) | `APP:deja-dup`, daily, keep at least 6 months; encrypted (the passphrase is kept on paper, not only in `APP:keepassxc`). **Runs only while `nserv` is logged in at the t430's screen** (its schedule lives in the desktop session): after every restart, log in (Nick, 2026-12-14: "I will log in every time") | `FOLDER:/media/nserv/n-t430/deja-dup-home` |

There are no `APP:clonezilla` images of the t430 (Nick, 2026-12-14).

**Its own tools:** `SCRIPT:install.sh(sh)`'s `server` profile, so its command line matches `MACHINE:main`'s (`DOC:install_profiles`([../install/install_profiles.md](../install/install_profiles.md))); `APP:etckeeper` keeps its `FOLDER:/etc` in git, so every change to a system setting is recorded; `APP:plocate` finds files by name (`locate`).

**The alert for home's backup:** `SCRIPT:check_deja-dup(sh)` (`FILE:~/.local/bin/check_deja-dup` on the t430) runs daily at 12:00 (`TIMER:check_deja-dup`, `nserv`'s own timer; it runs while `nserv` is logged out too, and catches up after the t430 was off), through a copy of `SCRIPT:run-job(sh)` (`FILE:~/.local/bin/run-job`), which emails you if it fails. It fails if `APP:deja-dup`'s last successful backup is over 36 hours old, if no file in `FOLDER:/media/nserv/n-t430/deja-dup-home` is that recent, or if that folder isn't there (the drive not mounted). A backup stuck waiting for its password counts as missing. `check_deja-dup --max-hours 0` makes it fail on purpose, to test the email. `APP:deja-dup` itself is unchanged.

**Its updates** are in the weekly health report, section "Backup server's updates" (`DOC:jobs-and-email_health-report`([../jobs-and-email/jobs-and-email_health-report.md](../jobs-and-email/jobs-and-email_health-report.md))). `nserv` isn't in the `docker` group, and the t430 runs no containers.

## How to

**Before a big change** (the upgrade to Ubuntu 24.04, due before April 2027): take a `APP:timeshift` snapshot by hand: `sudo timeshift --create --comments "before 24.04"`.

**Get the system back after a bad update:** `sudo timeshift --list`, then `sudo timeshift --restore` and pick the snapshot.

**Get a file of `nserv`'s back:** `APP:deja-dup` on the t430's screen, Restore.

## When something goes wrong

- **The t430 was restarted and nobody logged in:** its home backup doesn't run until someone logs in at its screen (Timeshift, Plex, Samba and Syncthing all run without a login). `SCRIPT:check_deja-dup(sh)` emails you after 36 hours.
- **An email "[job FAILED] check_deja-dup on nick-ThinkPad-T430":** look at the t430's screen: `APP:deja-dup` may be waiting for its password (it asks now and then, and for a restore test), or the drive may not be mounted. The reason is in `FILE:~/.local/state/logs/check_deja-dup.log` on the t430.
- **`SCRIPT:run-job(sh)` changed on `MACHINE:main`:** the t430's copy doesn't follow; copy it again (`scp ~/git_controlled/scripts/jobs/run-job/run-job nserv@10.0.0.3:.local/bin/run-job`).
- **A failed or missing backup, weekly:** `SCRIPT:report_health(py)` (the Sunday email) checks both over SSH: Déjà Dup flagged after 2 days, Timeshift after 8, and the daily check's last result; also flagged if the t430 can't be reached.
- **Both are on the same machine as what they protect:** they cover a failed system disk or a bad update, not losing the whole t430.

## Why it's set up this way

- **Timeshift for Plex** (2026-12-14): Plex keeps its library outside home, readable only by its own user; a system snapshot covers it without changing any permissions.
- **On the 4 TB drive:** a different disk from the system's, with 3 TB free.
- **A daily check that only reads** (2026-12-18, Nick: "we should have a thing that alerts for sure"; "let's not overcomplicate things"): it watches `APP:deja-dup` without changing how `APP:deja-dup` runs, and it runs on the t430 itself.
