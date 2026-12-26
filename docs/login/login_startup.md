---
description: Every program sway starts at login on `MACHINE:main`, what each is for, and how to add or remove one.
order: 2
applies-to: `MACHINE:main`
---

# Programs started at login

Applies to: `MACHINE:main`.

## How it works

sway starts each program from an `exec login-only <command>` line in `FILE:~/.config/sway/config`. `SCRIPT:login-only(sh)` runs the command, except inside a test sway (`SCRIPT:sway-test(sh)`, which sets `ENV:$SWAY_TEST`), where `SCRIPT:login-only(sh)` does nothing, so no second copies start. `exec` lines run only at login, not when the config is reloaded.

| Program | What it's for |
|---|---|
| `APP:swayidle` | after 5 minutes idle: lock the screen (`APP:swaylock`) and turn the keyboard light off; at 5½ minutes: screen off; lock before sleep |
| `APP:mako` | shows notifications |
| `PACKAGE:policykit-1-gnome`'s agent | the password window for apps that need root (`DOC:sway_apps-that-need-root`([../sway/sway_apps-that-need-root.md](../sway/sway_apps-that-need-root.md))) |
| `PACKAGE:update-notifier` | opens `APP:software-updater` when updates wait (`DOC:updates_automatic`([../updates/updates_automatic.md](../updates/updates_automatic.md))) |
| `gsd-disk-utility-notify` | warns when a disk is failing |
| `gsd-housekeeping` | warns when the disk is nearly full; empties old trash and temp files |
| `gsd-datetime` | sets the time zone automatically |
| `PACKAGE:udiskie` | mounts USB drives when plugged in |
| `APP:nm-applet` | the network icon in the tray |
| `APP:blueman-applet` | the Bluetooth icon in the tray; right-click for devices |
| `APP:copyq` | clipboard history |
| `APP:gammastep` | warm screen tint (3000 K) |
| `SCRIPT:battery-low-notify(sh)` | warns when the battery is low |
| `SCRIPT:notify_t430-backups(sh)` | popups when a backup starts, finishes or fails: `APP:deja-dup` and `APP:idrive` on the t430 and on `MACHINE:main` itself (`DOC:backups_overview`([../backups/backups_overview.md](../backups/backups_overview.md))) |
| `SCRIPT:reminder_blink(sh)` | the blink reminder |
| `APP:keepassxc` | the password manager, in the tray |
| `APP:kdeconnect-indicator` | `APP:kde-connect`'s tray icon (phone link) |
| `APP:firefox` | opens on workspace 2 |
| `SCRIPT:backup_deja-dup(sh) --if-missed` | backs up home if the 03:30 backup was missed (`DOC:backups_deja-dup`([../backups/backups_deja-dup.md](../backups/backups_deja-dup.md))) |
| the two display hand-over lines | `DOC:login_session`([login_session.md](login_session.md)) |

The `gsd-*` programs, `PACKAGE:update-notifier` and `PACKAGE:udiskie` are what GNOME ran at login that sway doesn't run by itself.

**GNOME's autostart folder is ignored:** sway doesn't read `FOLDER:~/.config/autostart`; only sway's `exec` lines start programs.

**Started by systemd, not sway:** `APP:syncthing` (a user service, from boot) and the timers.

## How to

**Add a program at login:** add `exec login-only <command>   # what it's for` to `FILE:~/.config/sway/config` (a link into `REPO:dotfiles`), check with `sway -C` (no output means no errors), commit `REPO:dotfiles`, then log out and in to start it.

**Remove one:** delete its line, `sway -C`, commit, log out and in (or stop the running copy: `pkill -f <command>`).

**Check what's running:** `pgrep -af <name>`.

## Where things are

| What | Where |
|---|---|
| The `exec` lines | `FILE:~/.config/sway/config` |
| `SCRIPT:login-only(sh)` | `FOLDER:$HOME_SCRIPTS/sway/login-only` |

## When something goes wrong

- **A program didn't start:** run its command in a terminal to see its error; `exec` lines run only at login, so after fixing, log out and in.

## Why it's set up this way

- **Everything through `SCRIPT:login-only(sh)`** (2026-12-06): a test sway started second copies of the night tint, the idle lock, the reminders and Firefox.
- **GNOME's helpers brought back one by one** (2026-12-10): only the ones wanted (update notices, disk warnings, housekeeping, time zone, USB mounting).
