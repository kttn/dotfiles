---
description: The updates you do yourself on `MACHINE:main` (apt upgrades, restarts, firmware, a new Ubuntu release): how you hear they're due, and how to do each.
order: 3
applies-to: `MACHINE:main`
---

# Updating by hand

Applies to: `MACHINE:main`.

## How it works

**How you hear an update is due:**
- `APP:software-updater` opens by itself when apt updates wait (started by `PACKAGE:update-notifier`);
- `SCRIPT:report_health(py)`, every Sunday, lists apt updates waiting (and how many are security fixes), whether a restart is needed and since when, snaps and flatpaks waiting, firmware updates, a new Ubuntu release, and a new `APP:nvim`; each with the command to run.

## How to

**Install the waiting apt updates:** accept the updates in `APP:software-updater`; or in a terminal:
```
sudo apt update
sudo apt upgrade
```
Then, if `FILE:/var/run/reboot-required` exists, restart when convenient.

**Firmware** (`MACHINE:main` only: `MACHINE:backup-server`'s BIOS runs in legacy mode, so `APP:fwupd` can't update it):
1. `fwupdmgr get-updates` lists them, each with its device ID.
2. Take a `APP:timeshift` snapshot first (`sudo timeshift --create --comments "before firmware"`), and plug in the charger.
3. One device at a time, BIOS first: `sudo fwupdmgr update <device-id> -y --no-reboot-check` (without `--no-reboot-check`, `-y` also answers yes to restarting at once).
4. Restart, charger still in: a BIOS update installs during the restart, with a Lenovo progress bar for a few minutes. Don't power off.
5. `fwupdmgr get-updates` again, then the next device (the Secure Boot keys: KEK, then db, then dbx), each followed by a restart.

**`APP:nvim`:** `install_nvim` installs the latest release (older ones stay in `FOLDER:~/.local/opt`); then, in `APP:nvim`, `:Lazy` to update plugins and `:checkhealth`.

**The tools outside apt** (each install script names the version it installs; change it there for a newer one):
- `APP:foot`: set `FOOT_VERSION` in `SCRIPT:install_foot(sh)`, then `install_foot` (rebuilds from source; `install_foot --check` lists missing build packages).
- `APP:zk`: `install_zk <version>`.
- An AppImage (`APP:logseq`): change its line in `FILE:$HOME_SCRIPTS/install/appimages/appimages.txt` to the newer release, then `install_appimages --update logseq`.
- uv tools (`APP:yt-dlp`): `uv tool upgrade --all`.
- Rust: `rustup update`. `APP:tree-sitter-cli`: `npm update -g tree-sitter-cli`.

**A new Ubuntu release:**
1. Check one is offered: `do-release-upgrade -c`.
2. Back up first: a `APP:clonezilla` image (`DOC:backups_clonezilla`([../backups/backups_clonezilla.md](../backups/backups_clonezilla.md))) and a `APP:timeshift` snapshot.
3. Run `do-release-upgrade`, and allow an hour or more.
4. After the restart, check that sway, the timers (`KEY:Super+t`) and `report_health` are all right.

24.04 is a long-term release, supported for years; the move to the next one can wait until it suits you.

## When something goes wrong

- **`apt upgrade` holds packages back:** most often phased updates (`DOC:updates_kinds`([updates_kinds.md](updates_kinds.md))); they install in a few days. If one stays held back, `sudo apt full-upgrade` may be needed.
- **After an update something breaks:** `APP:timeshift` can put the system back as it was before (`DOC:backups_timeshift`([../backups/backups_timeshift.md](../backups/backups_timeshift.md))).

## Why it's set up this way

- **A weekly list with the commands** (2026-12-11): you shouldn't have to remember which kinds of update to check, or how.
