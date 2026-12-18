---
description: Which updates install themselves on `MACHINE:main`, when, and how you'd know one failed.
order: 2
applies-to: `MACHINE:main`
---

# What updates itself

Applies to: `MACHINE:main`.

## How it works

| What | Updated by | When | If it fails |
|---|---|---|---|
| apt security fixes | `PACKAGE:unattended-upgrades` | daily, about 06:00–07:00, from the last fetched list | `SCRIPT:report_health(py)` ("automatic security updates") |
| snaps | `PACKAGE:snapd` | 4 times a day | `SCRIPT:report_health(py)` (snaps waiting) |
| flatpaks | `SCRIPT:update_flatpaks(sh)`, from `TIMER:update_flatpaks` | daily 12:30 | email; `SCRIPT:report_health(py)` |
| the list of firmware updates | `TIMER:fwupd-refresh` (installed with `PACKAGE:fwupd`) | daily | — (installing firmware is by hand) |
| the list of apt packages (apt update) | `TIMER:apt-daily` (Ubuntu's) | about once a day, at a random time | — |

**`SCRIPT:update_flatpaks(sh)`:** installs every flatpak update (apps and runtimes), then removes runtimes nothing uses any more, then checks that no update is still waiting; if one is, `SCRIPT:update_flatpaks(sh)` exits with an error and `SCRIPT:run-job(sh)` emails you.

**A new security fix can wait up to about a day and a half:** the list of packages arrives once a day at a random time, and the security fixes in it are installed the next morning. That's how Ubuntu's timers work, not a fault (checked 2026-12-18); `SCRIPT:report_health(py)` flags fixes that wait longer.

**What doesn't update itself:** the other apt updates (not security fixes), firmware, and a new Ubuntu release. For those, `PACKAGE:update-notifier` opens `APP:software-updater` when apt updates wait, and `SCRIPT:report_health(py)` lists everything waiting each Sunday (`DOC:updates_by-hand`([updates_by-hand.md](updates_by-hand.md))).

`PACKAGE:update-notifier` is started by sway at login (`DOC:sway_overview`([../sway/sway_overview.md](../sway/sway_overview.md))). Its tray icons have no menu under sway's bar; clicking them does nothing.

## How to

**See what the security updates installed:** `less /var/log/unattended-upgrades/unattended-upgrades.log`.

**See when snaps next refresh:** `snap refresh --time`.

**Run the flatpak updates now:** `KEY:Super+t`, pick `TIMER:update_flatpaks`, Ctrl+R; or `update_flatpaks`.

## Where things are

| What | Where |
|---|---|
| `PACKAGE:unattended-upgrades`' settings | `FILE:/etc/apt/apt.conf.d/20auto-upgrades`, `FILE:/etc/apt/apt.conf.d/50unattended-upgrades` |
| `PACKAGE:unattended-upgrades`' log | `FOLDER:/var/log/unattended-upgrades` |
| `SCRIPT:update_flatpaks(sh)` | `FOLDER:$HOME_SCRIPTS/updates/flatpaks` (with its README) |
| `SCRIPT:update_flatpaks(sh)`'s log | `FILE:$JOB_LOGS/update_flatpaks.log` |

## Why it's set up this way

- **Flatpaks from a timer** (2026-12-11): GNOME's Software app updated flatpaks in the background; under sway nothing did.
- **Only security fixes install by themselves:** the rest can change how programs behave, so you choose when.
