---
description: How apps that need root ask for your password on sway: the polkit agent, and `SCRIPT:timeshift-open(sh)` for `APP:timeshift`.
order: 1
applies-to: `MACHINE:main`
---

# Apps that need root

Applies to: `MACHINE:main`.

## How it works

An app that needs root gets it in one of two ways, and sway needs something extra for each.

| How the app gets root | What makes that work on sway | Example |
|---|---|---|
| The app asks a polkit agent to show a password window | `PACKAGE:policykit-1-gnome`'s agent, started by sway at login | GNOME Settings panels, `APP:software-updater` |
| The app must be started as root | a script for that app that starts the app with sudo | `SCRIPT:timeshift-open(sh)` for `APP:timeshift` |

**The polkit agent (the password window).** GNOME has a polkit agent built in; sway has none. So sway starts `PACKAGE:policykit-1-gnome`'s agent at login, from an `exec login-only` line in `FILE:~/.config/sway/config`. Without a polkit agent, an app that asks for root waits for a password window that never comes: started from a terminal, the app asks in that terminal; started from a key or the menu, the app seems to do nothing.

**`SCRIPT:timeshift-open(sh)`.** `APP:timeshift`'s own launcher (`timeshift-launcher`) starts `APP:timeshift` with `pkexec`. `pkexec` drops `ENV:$WAYLAND_DISPLAY`, the variable that tells a program which screen to draw on, so on sway `APP:timeshift`'s window never appears. `SCRIPT:timeshift-open(sh)` does this instead:
1. If `SCRIPT:timeshift-open(sh)` wasn't started in a terminal (from a key or the menu), `SCRIPT:timeshift-open(sh)` opens a small floating `APP:foot` terminal, titled "Timeshift: password", and runs itself again inside it.
2. `SCRIPT:timeshift-open(sh)` asks for your password with `sudo`.
3. `SCRIPT:timeshift-open(sh)` starts `timeshift-gtk` as root, detached from the terminal (`setsid`), passing on `ENV:$WAYLAND_DISPLAY`, `ENV:$XDG_RUNTIME_DIR` and `ENV:$DISPLAY`. The small terminal then closes, and `APP:timeshift` stays open.

Three ways to open `APP:timeshift`, all running `SCRIPT:timeshift-open(sh)`:
- `KEY:Super+Shift+t`;
- `KEY:Super+d`, type "Timeshift": the menu entry `FILE:~/.local/share/applications/timeshift-gtk.desktop`, our copy of the system's entry, with the same file name (so it replaces the system's) and `Exec=timeshift-open`;
- `KEY:Super+c`, the launch section.

A rule in `FILE:~/.config/sway/config` makes the small terminal float: `for_window [app_id="timeshift-open"] floating enable, resize set 600 200`.

**Another app that must be started as root** gets the same: a script like `SCRIPT:timeshift-open(sh)`, a key, and a menu entry with the system entry's file name.

## How to

**Open `APP:timeshift`:** `KEY:Super+Shift+t`, type your password in the small window.

**Open `APP:timeshift` from a terminal:** `timeshift-open` (asks for the password in that terminal).

## Where things are

| What | Where |
|---|---|
| `SCRIPT:timeshift-open(sh)` | `FOLDER:$HOME_SCRIPTS/sway/timeshift-open` (with its README) |
| `SCRIPT:timeshift-open(sh)`'s log | `FILE:~/.local/state/logs/timeshift-open.log` |
| The menu entry | `FILE:~/.local/share/applications/timeshift-gtk.desktop` (kept by `APP:chezmoi`) |
| The key, the float rule, the polkit agent's start line | `FILE:~/.config/sway/config` |

## When something goes wrong

- **Nothing opens after the password:** read `FILE:~/.local/state/logs/timeshift-open.log`.
- **An app asks for a password and no window shows:** check that the polkit agent runs: `pgrep -f polkit-gnome-authentication-agent-1`. If it doesn't, log out and in again (sway starts the polkit agent at login).

## Why it's set up this way

- **`PACKAGE:policykit-1-gnome`'s agent** (2026-12-07): already installed, small, and the password window GNOME apps expect.
- **sudo in a small terminal, not `pkexec`** (2026-12-07): `pkexec` loses the screen on sway, and `APP:timeshift` has no polkit rule that would let `APP:timeshift` be started another way.
