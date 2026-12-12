---
description: The weekly health report on `MACHINE:main`: what it checks, how to read it, and how to run it now.
order: 4
applies-to: `MACHINE:main`
---

# The health report

Applies to: `MACHINE:main`.

## How it works

`SCRIPT:report_health(py)` checks the whole machine and writes one report. `TIMER:report_health` runs `SCRIPT:report_health(py) --email` every Sunday at 10:00, which emails the report to `ENV:$REPORT_EMAIL` (`DOC:jobs-and-email_email`([jobs-and-email_email.md](jobs-and-email_email.md))). `SCRIPT:report_health(py)` only reads, and needs no root password.

**The report's sections:**

| Section | What it checks |
|---|---|
| repos | every repo in `ENV:$GIT_CONTROLLED`: uncommitted work and unpushed commits (unpushed only flagged if a day old), your repos and other people's clones apart |
| jobs | each `TIMER:`'s last run (from `FILE:~/.local/state/logs/<name>.last`): failed, or older than 2 days |
| disk | how full the disk is (warns over 80%), and the drive's health (from udisks) |
| updates | apt updates waiting (and how many are security updates), whether a restart is needed, whether automatic security updates ran, snaps, flatpaks, firmware (`APP:fwupd`), a new Ubuntu release, a new `APP:nvim` |
| backups | the age of each backup: `APP:deja-dup`'s last backup, `APP:timeshift`'s newest snapshot, `BRANCH:backup/nightly`, the `APP:clonezilla` log |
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
| Each weekly run's log | `FILE:~/.local/state/logs/report_health.log` |

## When something goes wrong

- **No report on Sunday:** `KEY:Super+t` shows `TIMER:report_health`'s last run and result; `FILE:~/.msmtp.log` shows whether the email left.

## Why it's set up this way

- **A weekly email, not desktop pop-ups** (2026-12-05): `PRINCIPLE:email-only-on-failure`([../docs_principles.md](../docs_principles.md#email-only-on-failure)) covers single failures; the weekly report covers everything else, in one place.
- **Reads only, no root** (2026-12-11): the report can run unattended, and never changes the machine.
