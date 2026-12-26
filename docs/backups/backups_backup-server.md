---
description: What `MACHINE:backup-server` (the t430) holds, and how the t430 itself is backed up.
order: 12
applies-to: `MACHINE:backup-server`
what: `MACHINE:backup-server` itself: its system (Plex's library included) and its home
kept-by: `APP:timeshift` (system) and `APP:deja-dup` (home), on the t430
where-to: `DRIVE:EXTERNAL:main-backup-drive` (`FOLDER:/media/nserv`)
when: system weekly (keep 2); home daily
if-fails: `SCRIPT:check_deja-dup(sh)` on the t430 emails you daily if home's backup is over 36 hours old; popups on `MACHINE:main` when a backup starts, finishes or fails; `SCRIPT:report_health(py)` checks both weekly over SSH
---

# The backup server (the t430)

Applies to: `MACHINE:backup-server`. Names: `DOC:docs_conventions`([../docs_conventions.md](../docs_conventions.md)).

## How it works

**What the t430 holds for other machines**, on `DRIVE:EXTERNAL:main-backup-drive` (4 TB, USB, ext4), `FOLDER:$T430_BACKUP_DRIVE` (`/media/nserv`):

| Folder | What | Kept by |
|---|---|---|
| `FOLDER:$T490_DEJA_DUP_BACKUPS` (`n-t490/deja-dup-home-new-3`) | `MACHINE:main`'s nightly home backups, since 2026-05-24 | `DOC:backups_deja-dup`([backups_deja-dup.md](backups_deja-dup.md)) |
| `FOLDER:n-t490/deja-dup-home-new-2` | the older chain, up to 2025-08-25; kept (Nick, Q133 6) | nothing new is added |
| `FOLDER:2025-10-24-19-52-restore-of-other-stuff` | a 2024 restore, 133 MB | — |
| `FOLDER:clonezilla_images` | the Clonezilla live ISO only (the images of `MACHINE:main` are on the external SSDs: `DOC:backups_clonezilla`([backups_clonezilla.md](backups_clonezilla.md))) | — |

**How the t430 itself is backed up** (set up 2026-12-14, Q137):

| What | How | Where |
|---|---|---|
| The system, everything but home, **Plex's library included** (`FOLDER:/var/lib/plexmediaserver`, which `nserv` can't read, so `APP:deja-dup` can't copy it) | `APP:timeshift`, weekly, keep 2; checked hourly by `FILE:/etc/cron.d/timeshift-hourly` | `FOLDER:/media/nserv/timeshift` |
| `nserv`'s home (about 79 GB) | `APP:deja-dup` 42.9, which uses `APP:duplicity` 0.8 (one full backup, then a small one each day), daily, keep at least 6 months; encrypted (the passphrase is kept on paper, not only in `APP:keepassxc`). **Runs only while `nserv` is logged in at the t430's screen** (its schedule lives in the desktop session): after every restart, log in (Nick, 2026-12-14: "I will log in every time") | `FOLDER:$T430_DEJA_DUP_BACKUPS` (`n-t430/deja-dup-home`) |

There are no `APP:clonezilla` images of the t430 (Nick, 2026-12-14).

**Its own tools:** `SCRIPT:install.sh(sh)`'s `server` profile, so its command line matches `MACHINE:main`'s (`DOC:install_profiles`([../install/install_profiles.md](../install/install_profiles.md))); `APP:etckeeper` keeps its `FOLDER:/etc` in git, so every change to a system setting is recorded; `APP:plocate` finds files by name (`locate`).

**The alert for home's backup:** `SCRIPT:check_deja-dup(sh)` (`FILE:~/.local/bin/check_deja-dup` on the t430) runs daily at 12:00 (`TIMER:check_deja-dup`, `nserv`'s own timer; it runs while `nserv` is logged out too, and catches up after the t430 was off), through a copy of `SCRIPT:run-job(sh)` (`FILE:~/.local/bin/run-job`), which emails you if it fails. It fails if `APP:deja-dup`'s last successful backup is over 36 hours old, if no file in `FOLDER:$T430_DEJA_DUP_BACKUPS` is that recent, if that folder isn't there (the drive not mounted), or if `APP:deja-dup`'s own setting names a different folder from `ENV:$T430_DEJA_DUP_BACKUPS` (`APP:deja-dup` keeps its own copy of the path and doesn't read env vars; `PRINCIPLE:locations-have-env-vars`([../docs_principles.md](../docs_principles.md#locations-have-env-vars))). A backup stuck waiting for its password counts as missing. `check_deja-dup --max-hours 0` makes it fail on purpose, to test the email. `APP:deja-dup` itself is unchanged.

**Popups on `MACHINE:main`:** `SCRIPT:notify_t430-backups(sh)`, started by sway at login, asks the t430 every 2 minutes over SSH (`SCRIPT:notify_t430-backups(sh)` only reads there) and pops up when a backup there starts, finishes or fails: `APP:deja-dup` ("started"; "done, took N min"; "didn't finish", urgent) and `APP:idrive` ("done" with its status and times; urgent if the status isn't `Success…`). Only `APP:deja-dup`'s own run counts as started, not `APP:duplicity` run by hand. It says nothing while the t430 can't be reached. Every popup is also written to `FILE:~/.local/state/notify_t430-backups/popups.log`. `notify_t430-backups --show` prints what `SCRIPT:notify_t430-backups(sh)` reads now, from the t430 and from `MACHINE:main`. **`MACHINE:main`'s own backups too** (since 2026-12-22): every 2 minutes `SCRIPT:notify_t430-backups(sh)` also reads `MACHINE:main`'s `APP:deja-dup` settings (`last-run`, `last-backup`) and the newest folder in `MACHINE:main`'s `APP:idrive` log folder (`FOLDER:/opt/IDriveForLinux/idriveIt/user_profile/nick/<account>/Backup/DefaultBackupSet/LOGS`, each named `<start>_<status>_<kind>`), and pops up the same messages, titled "t490: …". What `SCRIPT:notify_t430-backups(sh)` saw last is in `FILE:~/.local/state/notify_t430-backups/state`, so a restart doesn't repeat a popup. `SCRIPT:notify_t430-backups(sh)`'s source: `FOLDER:$HOME_SCRIPTS/backups/t430-notify` (README beside the script).

**Its updates** are in the weekly health report, section "Backup server's updates" (`DOC:jobs-and-email_health-report`([../jobs-and-email/jobs-and-email_health-report.md](../jobs-and-email/jobs-and-email_health-report.md))). Docker was removed from the t430 on 2026-12-18 (nothing used it).

## How to

**Before a big change** (the upgrade to Ubuntu 24.04, due before April 2027): take a `APP:timeshift` snapshot by hand: `sudo timeshift --create --comments "before 24.04"`.

**Get the system back after a bad update:** `sudo timeshift --list`, then `sudo timeshift --restore` and pick the snapshot.

**Get a file of `nserv`'s back:** `APP:deja-dup` on the t430's screen, Restore. It uses the password `APP:deja-dup` has saved.

**Test the backup with the paper passphrase** (every few months; the window's restore uses the saved password, so it doesn't test the paper): on `MACHINE:main`, `test_t430-restore`. It logs in to the t430, asks the passphrase once (typed into the t430; never saved), restores a random file older than 2 days into a temporary folder, compares it with the real file, deletes the folder, and says PASSED or FAILED. `test_t430-restore Documents/NAME` tests one file. Results: `FILE:~/.local/state/restore-test.log` on the t430. First passed 2026-12-20.

**The same by hand,** on the t430 (`ssh nserv@10.0.0.3`):
1. `duplicity list-current-files file://$T430_DEJA_DUP_BACKUPS | grep NAME` asks the passphrase and shows the file's path in the backup (`home/nserv/…`).
2. `duplicity restore --file-to-restore home/nserv/PATH file://$T430_DEJA_DUP_BACKUPS ~/restore-test/NAME` (newer `APP:duplicity` versions call it `--path-to-restore`); it prints nothing when it works.
3. `cmp ~/restore-test/NAME ~/PATH && echo SAME`, then `rm -r ~/restore-test`.

## When something goes wrong

- **The t430 was restarted and nobody logged in:** its home backup doesn't run until someone logs in at its screen (Timeshift, Plex, Samba and Syncthing all run without a login). `SCRIPT:check_deja-dup(sh)` emails you after 36 hours.
- **An email "[job FAILED] check_deja-dup on nick-ThinkPad-T430":** look at the t430's screen: `APP:deja-dup` may be waiting for its password (it asks now and then, and for a restore test), or the drive may not be mounted. The reason is in `FILE:~/.local/state/logs/check_deja-dup.log` on the t430.
- **`SCRIPT:run-job(sh)` changed on `MACHINE:main`:** the t430's copy doesn't follow; copy it again (`scp ~/git_controlled/scripts/jobs/run-job/run-job nserv@10.0.0.3:.local/bin/run-job`).
- **A failed or missing backup, weekly:** `SCRIPT:report_health(py)` (the Sunday email) checks both over SSH: Déjà Dup flagged after 2 days, Timeshift after 8, and the daily check's last result; also flagged if the t430 can't be reached.
- **`test_t430-restore` says FAILED (duplicity):** usually a wrong passphrase, or the drive isn't mounted. **FAILED (differs):** the file changed after the last backup; run it again.
- **No popups:** `pgrep -f notify_t430-backups`; start it with `swaymsg exec notify_t430-backups`.
- **Both are on the same machine as what they protect:** they cover a failed system disk or a bad update, not losing the whole t430.

## Why it's set up this way

- **Timeshift for Plex** (2026-12-14): Plex keeps its library outside home, readable only by its own user; a system snapshot covers it without changing any permissions.
- **On the 4 TB drive:** a different disk from the system's, with 3 TB free.
- **Popups, not only emails** (2026-12-18, Nick: "a little status popup like with deja on my t490"): the t490 has no SSH server, so the t430 can't send them; the t490 asks.
- **A restore test with the paper passphrase** (2026-12-20): the copy you'd need if both machines were lost is the one on paper; the saved password doesn't prove it.
- **A daily check that only reads** (2026-12-18, Nick: "we should have a thing that alerts for sure"; "let's not overcomplicate things"): it watches `APP:deja-dup` without changing how `APP:deja-dup` runs, and it runs on the t430 itself.
