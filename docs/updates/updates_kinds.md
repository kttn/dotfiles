---
description: What each kind of update or upgrade on `MACHINE:main` is, with the command for each; the words overlap in everyday use, the commands don't.
order: 1
applies-to: `MACHINE:main`
---

# The kinds of update

Applies to: `MACHINE:main`.

## How it works

| Kind | What it does | Command |
|---|---|---|
| **apt update** | downloads the latest lists of which package versions exist; installs nothing | `sudo apt update`; then `apt list --upgradable` shows what's waiting |
| **apt upgrade** | installs newer versions of the apt packages you have; never removes a package | `sudo apt upgrade` |
| **apt full-upgrade** | like apt upgrade, but may also remove or add packages when a newer version needs that (e.g. a new kernel series) | `sudo apt full-upgrade` |
| **security updates** | `PACKAGE:unattended-upgrades` installs Ubuntu's security fixes by itself, daily | (automatic: `DOC:updates_automatic`([updates_automatic.md](updates_automatic.md))) |
| **Software Updater** | `APP:software-updater`: the window that opens when updates wait; the same as apt upgrade, with a list to click through | opens by itself, or `update-manager` |
| **snap refresh** | updates snaps (e.g. `APP:firefox`) | automatic; by hand `sudo snap refresh`; waiting `snap refresh --list` |
| **flatpak update** | updates flatpak apps and their runtimes | automatic (`TIMER:update_flatpaks`); by hand `flatpak update` |
| **firmware update** | updates the laptop's own firmware (BIOS, drive), from the vendor through LVFS | `fwupdmgr get-updates`, then `fwupdmgr update` and a restart |
| **release upgrade** | moves Ubuntu to its next version (e.g. 24.04 to 26.04): the whole system, not packages; an hour or more | `do-release-upgrade -c` (is one offered?), `do-release-upgrade` |
| **restart needed** | some updates (the kernel, `libc6`, `dbus`) take effect only after a restart | `FILE:/var/run/reboot-required` exists until then; `FILE:/var/run/reboot-required.pkgs` names the packages |

**Phased updates:** Ubuntu releases some updates to a share of machines at a time, so `apt list --upgradable` often shows a few packages (about 15) that `apt upgrade` holds back for a few days. That's normal; they install once their phase reaches `MACHINE:main`.

**Where apt gets packages** (`FOLDER:/etc/apt/sources.list.d`, checked 2026-12-18):

| Source | For | On |
|---|---|---|
| Ubuntu (`ubuntu.sources`) | everything from Ubuntu, and its security fixes | yes |
| Docker (`docker.list`) | `APP:docker`, for the agent sandbox | yes |
| VS Code (`vscode.sources`) | `APP:code` | yes |
| CopyQ PPA (`hluk-ubuntu-copyq-noble`) | a newer `APP:copyq` than Ubuntu's | yes |
| Brightness Controller PPA | the brightness app | yes |
| Google Chrome, Microsoft Edge | the browsers | off (`Enabled: no`) |
| the 22.04 install disc (`third-party.sources`) | left from the install | off |

The sources for Ubuntu 22.04 were removed when the t490 moved to 24.04 (archived in `FOLDER:~/archive`).

## Why it's set up this way

- **One table, one meaning per word** (2026-12-11): "update" and "upgrade" overlap in everyday use; in Ubuntu each command does one thing.
