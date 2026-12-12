---
description: Snapshots of the system on `MACHINE:main` (everything but home), for undoing a bad update or a broken setting.
order: 2
applies-to: `MACHINE:main`
what: The system (everything but home)
kept-by: `APP:timeshift`
where-to: `MACHINE:main`'s own disk, `FOLDER:/timeshift`
when: at boot, daily, weekly, monthly
if-fails: `SCRIPT:report_health(py)` (newest snapshot's age)
---

# Timeshift: the system

Applies to: `MACHINE:main`.

## How it works

`APP:timeshift` takes snapshots of the system files of `MACHINE:main`. The snapshots are for undoing a bad update or a broken setting. They don't contain or affect user data in any way: `FOLDER:/home/nick` and `FOLDER:/home/rob` are left out. The snapshots are on `MACHINE:main`'s own disk, so they don't help if that disk dies (`DOC:backups_clonezilla`([backups_clonezilla.md](backups_clonezilla.md)) does).

| Snapshot | When | How many `APP:timeshift` keeps |
|---|---|---|
| boot | 10 minutes after each start-up | 3 |
| daily | once a day | 3 |
| weekly | once a week | 1 |
| monthly | once a month | 1 |
| hourly | off | — |

**What starts the snapshots:** two lines for root's cron, installed by `APP:timeshift`:
- `FILE:/etc/cron.d/timeshift-boot` takes the boot snapshot, 10 minutes after start-up;
- `FILE:/etc/cron.d/timeshift-hourly` runs `timeshift --check` every hour, which takes a daily, weekly or monthly snapshot only when one is due.

When a kind has more snapshots than its count, `APP:timeshift` deletes the oldest of that kind.

## How to

**Open `APP:timeshift`:** `KEY:Super+Shift+t`, then type your password in the small window. Why `APP:timeshift` needs its own launcher on sway: `DOC:sway_apps-that-need-root`([../sway/sway_apps-that-need-root.md](../sway/sway_apps-that-need-root.md)).

**Undo a bad update:** open `APP:timeshift` → pick a snapshot from before the update → Restore → restart.

**Take a snapshot now** (e.g. before a big change): open `APP:timeshift` → Create.

## Where things are

| What | Where |
|---|---|
| `APP:timeshift`'s settings | `FILE:/etc/timeshift/timeshift.json` (root's) |
| The snapshots | `FOLDER:/timeshift/snapshots` |
| `APP:timeshift`'s logs | `FOLDER:/var/log/timeshift` |
| What starts the snapshots | `FILE:/etc/cron.d/timeshift-boot`, `FILE:/etc/cron.d/timeshift-hourly` |

## When something goes wrong

- **`SCRIPT:report_health(py)` says the newest snapshot is old:** open `APP:timeshift` and look at the list of snapshots and the message line; check `FOLDER:/var/log/timeshift`, and that the disk isn't full (`df -h /`).

## Why it's set up this way

- **The schedule and counts** were set before 2026-12; the reason isn't recorded.
- **Home left out:** home is backed up by `DOC:backups_deja-dup`([backups_deja-dup.md](backups_deja-dup.md)); restoring the system must never change your files.
