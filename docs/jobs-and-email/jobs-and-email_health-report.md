---
description: The weekly health report, run on `MACHINE:main` and also covering `MACHINE:backup-server`: what it checks, how to read it, and how to run it now.
order: 4
applies-to: `MACHINE:main` (and `MACHINE:backup-server`, read over SSH)
---

# The health report

Applies to: `MACHINE:main`, and `MACHINE:backup-server` read over SSH. Names: `DOC:docs_conventions`([../docs_conventions.md](../docs_conventions.md)).

## How it works

`SCRIPT:report_health(py)` checks the whole machine and writes one report. `TIMER:report_health` runs `SCRIPT:report_health(py) --email` every Sunday at 10:00, which emails the report to `ENV:$REPORT_EMAIL` (`DOC:jobs-and-email_email`([jobs-and-email_email.md](jobs-and-email_email.md))). `SCRIPT:report_health(py)` only reads, and needs no root password.

**The report's sections:**

| Section | What it checks |
|---|---|
| repos | every repo in `ENV:$GIT_CONTROLLED`: uncommitted work and unpushed commits (unpushed only flagged if a day old), your repos and other people's clones apart; repos elsewhere in home that `ENV:$GIT_CONTROLLED` doesn't cover, unless listed in `FILE:repos-outside.txt` beside the script (other people's code belongs in `FOLDER:~/src`) |
| jobs | each `TIMER:`'s last run (from `FILE:$JOB_LOGS/<name>.last`): failed, or older than 2 days |
| disk | how full the disk is (warns over 80%); each drive's health, from the files the root job `FILE:/etc/cron.daily/drive-health` saves daily with `smartctl`: flagged if the drive's own check failed, on an NVMe warning or media errors, on any reallocated, pending or uncorrectable sectors, at 80% wear, at 60 °C, or if the file is over 3 days old; drives named by their `DRIVE:` names (`DOC:docs_conventions`([../docs_conventions.md](../docs_conventions.md))) |
| updates | apt updates waiting (and how many are security updates), whether a restart is needed, whether automatic security updates ran, snaps, flatpaks, firmware (`APP:fwupd`), a new Ubuntu release, a new `APP:nvim` |
| backups | the age of each backup: `APP:deja-dup`'s last backup, `APP:timeshift`'s newest snapshot, `BRANCH:backup/nightly`, the `APP:clonezilla` log |
| backup server's own backups | `MACHINE:backup-server`, over SSH: `APP:deja-dup`'s last backup of its home (after 2 days), its newest `APP:timeshift` snapshot (after 8 days), its nightly `APP:chezmoi` update, the last result of its daily Déjà Dup check, and its drives' health; flagged if the t430 can't be reached (`DOC:backups_backup-server`([../backups/backups_backup-server.md](../backups/backups_backup-server.md))) |
| backup server's updates | the same update checks as "updates", on `MACHINE:backup-server`, over SSH without sudo; firmware: none (its BIOS runs in legacy mode); a new Ubuntu release flagged, since 22.04's support ends April 2027 |
| secrets scan | the weekly secrets scan's status (`DOC:secrets_handling`([../secrets/secrets_handling.md](../secrets/secrets_handling.md))): flagged on any new finding, or if the last scan is over 8 days old |
| configs | config folders and dotfiles `APP:chezmoi` doesn't manage (counted, a few named), and changes in `REPO:dotfiles` not committed |
| env | env vars in `FILE:~/.config/shell-config/env` that point at a path that doesn't exist |
| docker | stopped containers piling up (more than 3) |

Each section says in one line what's fine; anything to look at starts with "!", and the top of the report says how many "!" lines there are. The report also gives the command to fix what it can.

## How to

**Run it now:** `report_health` (printed in the terminal); `report_health --email` (emailed); `report_health --no-network` (skips the checks that ask the internet: firmware, a new Ubuntu, a new `APP:nvim`).

## Where things are

| What | Where |
|---|---|
| `SCRIPT:report_health(py)` | `FOLDER:$HOME_SCRIPTS/reports/health` (with its README) |
| `TIMER:report_health`, `SERVICE:report_health` | `FOLDER:$HOME_SCRIPTS/jobs/timers` |
| Each weekly run's log | `FILE:$JOB_LOGS/report_health.log` |
| Drive health files (both machines) | `FOLDER:/var/lib/drive-health/<serial>.json`, written by the root job `FILE:/etc/cron.daily/drive-health`; `APP:smartd` also watches the drives |
| The machine it reads over SSH | `ENV:$BACKUP_SERVER` (default `nserv@10.0.0.3`), with your SSH key |

## When something goes wrong

- **"not reachable over SSH":** the t430 is off, or its SSH key isn't accepted; both t430 sections are skipped that week.
- **No report on Sunday:** `KEY:Super+t` shows `TIMER:report_health`'s last run and result; `FILE:~/.msmtp.log` shows whether the email left.

## Why it's set up this way

- **A weekly email, not desktop pop-ups** (2026-12-05): `PRINCIPLE:email-only-on-failure`([../docs_principles.md](../docs_principles.md#email-only-on-failure)) covers single failures; the weekly report covers everything else, in one place.
- **Reads only, no root** (2026-12-11): the report can run unattended, and never changes the machine.
