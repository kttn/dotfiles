---
description: The keys added to sway on `MACHINE:main` (on top of sway's defaults), and where the full list is.
order: 2
applies-to: `MACHINE:main`
---

# Keys

Applies to: `MACHINE:main`.

## How it works

`$mod` is the Super key. sway's own default keys are kept (e.g. `KEY:Super+Enter` a terminal, `KEY:Super+d` the app menu, `KEY:Super+<number>` a workspace). The full list, with every key marked *(added)* that isn't sway's default, is the cheat sheet `FILE:$CHEATSHEETS/sway.md`: `KEY:Super+/` shows it.

**The keys added:**

| Key | What it does |
|---|---|
| `KEY:Super+c` | `SCRIPT:config-launcher(sh)`: open a config, script or doc; start a desk; launch an app (`DOC:sway_config-launcher`([sway_config-launcher.md](sway_config-launcher.md))) |
| `KEY:Super+t` | `SCRIPT:timers(sh)`: every scheduled job, with each job's runs and logs (`DOC:jobs-and-email_timers`([../jobs-and-email/jobs-and-email_timers.md](../jobs-and-email/jobs-and-email_timers.md))) |
| `KEY:Super+Shift+t` | `APP:timeshift`, through `SCRIPT:timeshift-open(sh)` (`DOC:sway_apps-that-need-root`([sway_apps-that-need-root.md](sway_apps-that-need-root.md))) |
| `KEY:Super+/` | pick a cheat sheet from `FOLDER:$CHEATSHEETS`; shown with `APP:glow` in a floating terminal |
| `KEY:Super+i` | GNOME Settings (it refuses to run outside GNOME, so its launcher `FILE:~/.local/share/applications/org.gnome.Settings.desktop`, kept by `APP:chezmoi`, starts it with `XDG_CURRENT_DESKTOP=GNOME`) |
| `KEY:Super+p` | `APP:kde-connect`'s window |
| `KEY:Super+Shift+r` | `SCRIPT:ai_run(sh)`: run the step the AI prepared |
| `KEY:Super+Ctrl+r` | `FILE:~/remember.md`, small things to remember, in `APP:nvim`, tiled like any window (`:wq` closes it) |
| `KEY:Super+n` | `SCRIPT:sway-test(sh)`: a test sway in a window (`DOC:sway_sway-test`([sway_sway-test.md](sway_sway-test.md))) |
| `KEY:Super+Escape` | keys back to this sway, from passthrough (used while `SCRIPT:sway-test(sh)` runs) |
| `KEY:Super+Tab` | the previous workspace |
| `KEY:Super+Ctrl+l` | lock the screen |
| `KEY:Super+Shift+e` | log out (then y; n or Esc cancels) |
| `KEY:Ctrl+Alt+s` | `SCRIPT:copy-stamp(sh)`: types a stamp (`YYYYMMDDHHMMSS`) into the focused window |
| volume, mic, brightness keys | `APP:pactl`, `APP:brightnessctl` (5% a press) |
| `KEY:Print` / `KEY:Shift+Print` | a screenshot of an area / the whole screen, to the clipboard and saved as `FILE:~/Pictures/SwayScreenshots/screenshot-DATE-TIME.png` (the folder is made at the first screenshot) |

**Modes** (keys that work only while the mode is on): `resize` (`KEY:Super+r`), `log out? y/n` (`KEY:Super+Shift+e`), `passthrough` (every key goes to the focused window; only `KEY:Super+Escape` is sway's).

## How to

**See every key:** `KEY:Super+/`, pick "sway"; or `sway_help`.

**Add a key:** add a `bindsym <key> exec <command>` line to `FILE:~/.config/sway/config`, add the key to `FILE:$CHEATSHEETS/sway.md` marked *(added)*, check with `sway -C`, reload (`KEY:Super+Shift+c`), commit `REPO:dotfiles`.

## Where things are

| What | Where |
|---|---|
| The keys | `FILE:~/.config/sway/config` (a link into `REPO:dotfiles`) |
| The cheat sheet | `FILE:$CHEATSHEETS/sway.md` (in `REPO:dotfiles`) |

## When something goes wrong

- **A key does nothing:** `sway -C` shows config errors; the command may need an env var or PATH entry (keys get sway's env: `DOC:login_session`([../login/login_session.md](../login/login_session.md))).

## Why it's set up this way

- **Every added key in the cheat sheet, marked** (2026-12-05): one list to look up, and what's ours stands apart from sway's defaults.
