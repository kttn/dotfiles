---
description: What `MACHINE:backup-server` (the t430) holds, and how the t430 itself is backed up.
order: 12
applies-to: `MACHINE:backup-server`
what: `MACHINE:backup-server` itself: its system (Plex's library included) and its home
kept-by: `APP:timeshift` (system) and `APP:deja-dup` (home), on the t430
where-to: `DRIVE:EXTERNAL:main-backup-drive` (`FOLDER:/media/nserv`)
when: system weekly (keep 2); home daily
if-fails: `SCRIPT:report_health(py)` (checks both over SSH)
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
| `nserv`'s home (about 79 GB) | `APP:deja-dup`, daily, keep at least 6 months; not encrypted. **Runs only while `nserv` is logged in at the t430's screen** (its schedule lives in the desktop session): after every restart, log in (Nick, 2026-12-14: "I will log in every time") | `FOLDER:/media/nserv/n-t430/deja-dup-home` |

There are no `APP:clonezilla` images of the t430 (Nick, 2026-12-14).

## How to

**Before a big change** (the upgrade to Ubuntu 24.04, due before April 2027): take a `APP:timeshift` snapshot by hand: `sudo timeshift --create --comments "before 24.04"`.

**Get the system back after a bad update:** `sudo timeshift --list`, then `sudo timeshift --restore` and pick the snapshot.

**Get a file of `nserv`'s back:** `APP:deja-dup` on the t430's screen, Restore.

## When something goes wrong

- **The t430 was restarted and nobody logged in:** its home backup doesn't run until someone logs in at its screen (Timeshift, Plex, Samba and Syncthing all run without a login).
- **A failed or missing backup:** `SCRIPT:report_health(py)` (the Sunday email) checks both over SSH: Déjà Dup flagged after 2 days, Timeshift after 8; also flagged if the t430 can't be reached.
- **Both are on the same machine as what they protect:** they cover a failed system disk or a bad update, not losing the whole t430.

## Why it's set up this way

- **Timeshift for Plex** (2026-12-14): Plex keeps its library outside home, readable only by its own user; a system snapshot covers it without changing any permissions.
- **On the 4 TB drive:** a different disk from the system's, with 3 TB free.
