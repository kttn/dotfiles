---
description: The scheduled jobs that come with Ubuntu and installed packages (not yours), on both machines: what each does, and crash reports.
order: 5
applies-to: `MACHINE:main`, `MACHINE:backup-server`
---

# System jobs (from packages)

Applies to: `MACHINE:main`, `MACHINE:backup-server`. Names: `DOC:docs_conventions`([../docs_conventions.md](../docs_conventions.md)).

## How it works

**Besides your own jobs** (`DOC:jobs-and-email_timers`([jobs-and-email_timers.md](jobs-and-email_timers.md))), packages bring their own: system timers (`systemctl list-timers`) and files in `FOLDER:/etc/cron.*`. None of them email you; you only need to know they exist. Both machines have most of them (checked 2026-12-18).

| Job | What it does | When |
|---|---|---|
| `TIMER:apt-daily`, `TIMER:apt-daily-upgrade` | fetch the package lists; install security fixes (`DOC:updates_automatic`([../updates/updates_automatic.md](../updates/updates_automatic.md))) | daily |
| `TIMER:fwupd-refresh` | fetches the list of firmware updates | daily |
| `TIMER:etckeeper` (and `FILE:/etc/cron.daily/etckeeper`) | commits any change in `FOLDER:/etc` to its own git | daily |
| `TIMER:plocate-updatedb` | rebuilds the file-name index for `locate` | daily |
| `TIMER:fstrim` | tells the SSD which blocks are free (keeps it fast) | weekly |
| `TIMER:e2scrub_all` | checks the file systems for errors | weekly |
| `TIMER:logrotate`, `TIMER:dpkg-db-backup`, `TIMER:man-db`, `TIMER:systemd-tmpfiles-clean` | rotate logs; back up the package database; rebuild the man index; clear old temp files | daily |
| `TIMER:apport-autoreport` | sends crash reports to Ubuntu (below) | every few hours |
| `TIMER:update-notifier-download`, `TIMER:motd-news`, `TIMER:anacron` | Ubuntu's notices; runs daily cron jobs missed while the machine was off | daily |
| `FILE:/etc/cron.d/timeshift-hourly` (and `timeshift-boot` on `MACHINE:main`) | `APP:timeshift`'s snapshots | hourly; at boot |
| `FILE:/etc/cron.daily/google-chrome`, `microsoft-edge` | the browsers' own repo check (`MACHINE:main`) | daily |
| `TIMER:launchpadlib-cache-clean` (a user timer, from `PACKAGE:python3-launchpadlib`) | clears the cache of the library Ubuntu's tools use to talk to Launchpad | on `PACKAGE:python3-launchpadlib`'s own schedule |

**Only on `MACHINE:main`, set up here:** `FILE:/etc/cron.daily/drive-health` (drive health, root) and `FILE:/etc/cron.hourly/docker-status` (container counts for the report: `DOC:install_agent-sandbox`([../install/install_agent-sandbox.md](../install/install_agent-sandbox.md))).

**Only on `MACHINE:main`, from packages:** `TIMER:idrive-wakeup` (`APP:idrive`'s); `FILE:/etc/cron.d/sysstat` (it comes with Ubuntu; switched off in `FILE:/etc/default/sysstat`, so it does nothing). Removed 2026-12-18: `TIMER:wake` (an old second `APP:deja-dup` run at 12:30, made 2024-11-13, failing daily since sway; archived in `ENV:$ARCHIVE`) and `PACKAGE:rsnapshot` (installed, never scheduled; its settings archived).

**Crash reports:** when a program crashes, `PACKAGE:apport` writes a report to `FOLDER:/var/crash`, and `PACKAGE:update-notifier` may pop up about it. Apport is on, and reports are sent to Ubuntu automatically. Clearing old reports isn't automatic.

## How to

- **List every timer:** `systemctl list-timers --all`.
- **Clear old crash reports:** `sudo rm /var/crash/*` (when nothing is being investigated).

## Why it's set up this way

- **Package jobs left as they come:** they're Ubuntu's defaults; changing them isn't worth it unless one causes trouble.
