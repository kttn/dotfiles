---
description: The desktop (sway) on `MACHINE:main`, and what's different from GNOME.
applies-to: `MACHINE:main`
---

# Sway

Applies to: `MACHINE:main`. Names: `DOC:docs_conventions`([../docs_conventions.md](../docs_conventions.md)).

How sway is set up: the keys, `KEY:Super+c`, the bar and tray, idle and lock, the test sway, workspaces and desks, and apps that need root. What sway starts at login: `DOC:login_startup`([../login/login_startup.md](../login/login_startup.md)). sway's config is `FILE:~/.config/sway/config`, a link into `REPO:dotfiles`; check a change with `sway -C`.

<!-- pages:start -->
| Page | About |
|---|---|
| `DOC:sway_apps-that-need-root`([sway_apps-that-need-root.md](sway_apps-that-need-root.md)) | How apps that need root ask for your password on sway: the polkit agent, and `SCRIPT:timeshift-open(sh)` for `APP:timeshift`. |
| `DOC:sway_keys`([sway_keys.md](sway_keys.md)) | The keys added to sway on `MACHINE:main` (on top of sway's defaults), and where the full list is. |
| `DOC:sway_config-launcher`([sway_config-launcher.md](sway_config-launcher.md)) | `KEY:Super+c`: one picker to open any config file, script or doc, start a desk, or launch an app. |
| `DOC:sway_bar-and-tray`([sway_bar-and-tray.md](sway_bar-and-tray.md)) | sway's bar on `MACHINE:main`: the status line (battery, volume, clock) and the tray icons, and what clicking each does. |
| `DOC:sway_idle-and-lock`([sway_idle-and-lock.md](sway_idle-and-lock.md)) | What happens on `MACHINE:main` when you leave it: the lock, the keyboard light, the screen turning off, and sleep. |
| `DOC:sway_sway-test`([sway_sway-test.md](sway_sway-test.md)) | `SCRIPT:sway-test(sh)`: a second sway in a window, for trying config changes without logging out. |
| `DOC:sway_workspaces-and-desks`([sway_workspaces-and-desks.md](sway_workspaces-and-desks.md)) | Workspaces on `MACHINE:main`, which apps open where, and desks (a set of windows for one task, started together). |
<!-- pages:end -->
