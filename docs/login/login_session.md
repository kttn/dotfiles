---
description: The login screen, the sway session entry, how env vars reach sway and everything sway starts, and logging out.
order: 1
applies-to: `MACHINE:main`
---

# The session

Applies to: `MACHINE:main`.

## How it works

**The login screen:** `APP:gdm` (GNOME's login manager). No automatic login: a password is needed at boot and after logging out (`FILE:/etc/gdm3/custom.conf` sets nothing).

**The session entry:** "Sway (login shell)", the file `FILE:/usr/share/wayland-sessions/sway-login.desktop`, with `Exec=bash -lc sway`. The entry was picked once from the gear menu on the login screen; `APP:gdm` remembers it. Because `bash -lc` is a login shell, bash reads `FILE:~/.profile` before starting sway, and `FILE:~/.profile` loads `FILE:~/.config/shell-config/env`. So sway, its keys and every program sway starts have the full PATH and all env vars. The entry also says `DesktopNames=sway`, so `ENV:$XDG_CURRENT_DESKTOP` is `sway`, and the desktop portal (`PACKAGE:xdg-desktop-portal-wlr`) serves apps their file pickers and screen sharing (the original entry, without the line, is in `ENV:$ARCHIVE`).

**No `FILE:~/.bash_profile` or `FILE:~/.bash_login`:** either would make bash skip `FILE:~/.profile`.

**Handing the display to systemd and D-Bus:** two `exec login-only` lines in `FILE:~/.config/sway/config` (`systemctl --user import-environment …` and `dbus-update-activation-environment --systemd …`) tell systemd user services and D-Bus which display sway is on, so programs that systemd and D-Bus start (e.g. `APP:deja-dup` from `TIMER:backup_deja-dup`) open on the screen. These lines replace Ubuntu's `include /etc/sway/config.d/*`, and run through `SCRIPT:login-only(sh)` so that a test sway (`SCRIPT:sway-test(sh)`) can't point systemd at the test sway's display.

**Linger** is on (`loginctl enable-linger`): systemd user services and timers run from boot and while you're logged out.

## How to

**Log out:** `KEY:Super+Shift+e`, then y (n or Esc cancels); or `relog` in a terminal.

**Pick the session again** (e.g. after a reinstall): on the login screen, click your name, then the gear at the bottom right, pick "Sway (login shell)", then type the password.

**Make the session entry on a new machine:** `SCRIPT:install.sh(sh)` writes it (step `session`: `DOC:install_install-sh`([../install/install_install-sh.md](../install/install_install-sh.md))).

## Where things are

| What | Where |
|---|---|
| The session entry | `FILE:/usr/share/wayland-sessions/sway-login.desktop` |
| What's read before sway starts | `FILE:~/.profile`, then `FILE:~/.config/shell-config/env` |
| The display hand-over lines | `FILE:~/.config/sway/config` |
| `APP:gdm`'s settings | `FILE:/etc/gdm3/custom.conf` |

## When something goes wrong

- **A key or startup program can't find a command or env var:** the session didn't start through the login shell; check the gear menu says "Sway (login shell)", and that no `FILE:~/.bash_profile` exists.
- **Files, or another app's file picker, freezes after a change to the session or the portal:** user services survive logging out (linger), so the old portal is still running; restart it: `systemctl --user restart xdg-desktop-portal xdg-desktop-portal-gtk`.
- **A timer's program can't open its window** (e.g. `APP:deja-dup` fails with "Failed to open display"): the display hand-over lines didn't run; log out and in.

## Why it's set up this way

- **A login shell for sway** (2026-12-02): the plain sway session doesn't read `FILE:~/.profile`, so programs started from sway's keys lacked PATH and env vars.
- **`DesktopNames=sway`** (2026-12-15): without it the portal didn't know which desktop was running, and Files froze.
- **The hand-over lines behind `SCRIPT:login-only(sh)`** (2026-12-10): run inside `SCRIPT:sway-test(sh)`, the lines from Ubuntu's include pointed systemd at the test sway's display, and `APP:deja-dup`'s nightly runs failed for five nights.
