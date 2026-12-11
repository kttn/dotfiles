# Sway

How the desktop (sway) is set up, and what's different from GNOME. Started 2026-12-11 with one part; the rest (keys, start-up, the bar and tray, idle and lock, `sway-test`) is to come.

## Apps that need root

### At a glance

| How the app asks | What handles it under sway | Example |
|---|---|---|
| Through polkit (a password window) | PACKAGE:policykit-1-gnome's agent, started by sway at login | GNOME Settings panels, APP:Software Updater |
| Needs to be started as root | its own launcher, a script using sudo | SCRIPT:timeshift-open(sh) for APP:Timeshift |

### How it works

**The password window.** An app that needs root asks a *polkit agent* to show a password window. GNOME has one built in; sway has none. So sway starts PACKAGE:policykit-1-gnome's agent at login (an `exec login-only` line in FILE:~/.config/sway/config). Without it, such apps ask in the terminal they were started from or, started from a key or the menu, can't ask at all and seem to do nothing.

**Apps started as root: SCRIPT:timeshift-open(sh).** APP:Timeshift's own launcher (`timeshift-launcher`) uses `pkexec`, which drops the variables that tell a program where the screen is (ENV:$WAYLAND_DISPLAY), so under sway its window never appears. SCRIPT:timeshift-open(sh) does this instead:
1. If it wasn't started in a terminal (from a key or the menu), it opens a small floating terminal (APP:foot, title "Timeshift: password") and runs itself there.
2. It asks for your password with `sudo`.
3. It starts `timeshift-gtk` as root, detached (`setsid`), passing ENV:$WAYLAND_DISPLAY, ENV:$XDG_RUNTIME_DIR and ENV:$DISPLAY, so the small terminal closes and APP:Timeshift stays open.

The three ways to open APP:Timeshift all run it:
- KEY:Super+Shift+t;
- KEY:Super+d, "Timeshift": the menu entry FILE:~/.local/share/applications/timeshift-gtk.desktop, our copy of the system one with `Exec=timeshift-open`;
- KEY:Super+c, the launch section.

A sway rule makes its small terminal float (`for_window [app_id="timeshift-open"] floating enable, resize set 600 200`).

Another app that needs starting as root gets the same treatment: a script like SCRIPT:timeshift-open(sh), a key, and a menu entry of the same name as the system's.

### How to

**Open APP:Timeshift:** KEY:Super+Shift+t, type your password in the small window.

**From a terminal:** `timeshift-open` (asks for the password in that terminal).

### Where things are

| What | Where |
|---|---|
| SCRIPT:timeshift-open(sh) | FOLDER:scripts/sway/timeshift-open (with its README) |
| Its log | `~/.local/state/logs/timeshift-open.log` |
| The menu entry | FILE:~/.local/share/applications/timeshift-gtk.desktop (in chezmoi) |
| The key, the float rule, the polkit agent line | FILE:~/.config/sway/config |

### When something goes wrong

- **Nothing opens after the password:** look at `~/.local/state/logs/timeshift-open.log`.
- **An app asks for a password and nothing shows:** check the agent is running: `pgrep -f polkit-gnome-authentication-agent-1`. If not, log out and in (it starts at login).

### Why it's set up this way

- **The agent from PACKAGE:policykit-1-gnome** (2026-12-07): already installed, small, and the same window GNOME apps expect.
- **sudo in a small terminal, not `pkexec`** (2026-12-07): `pkexec` loses the screen under sway, and APP:Timeshift has no polkit rule that would let it be started another way.
