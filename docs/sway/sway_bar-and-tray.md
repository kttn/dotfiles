---
description: sway's bar on `MACHINE:main`: the status line (battery, volume, clock) and the tray icons, and what clicking each does.
order: 4
applies-to: `MACHINE:main`
---

# The bar and the tray

Applies to: `MACHINE:main`.

## How it works

`APP:swaybar`, sway's own bar, runs at the top of the screen.
- **The status line** (right side) is written by `SCRIPT:status.sh(sh)`: battery, volume, clock.
- **The tray** shows the icons of programs that have a tray icon. A left click sends the program "activate"; a right click opens the program's menu, if it has one.

| Tray icon | Left click | Right click |
|---|---|---|
| `APP:keepassxc` | shows or hides the `APP:keepassxc` window | menu |
| `APP:copyq` | shows the `APP:copyq` window | menu |
| `APP:kde-connect` | nothing | menu (the full `APP:kde-connect` window: `KEY:Super+p`) |
| `APP:blueman` (Bluetooth) | opens its window (slow to start) | — |
| `APP:nm-applet` (network) | nothing | nothing (its menu needs the bar to draw it, which `APP:swaybar` 1.9 cannot; found 2026-12-15) |
| `PACKAGE:update-notifier` | nothing | nothing (no menu under `APP:swaybar`) |
| `PACKAGE:udiskie` | — | menu |

The bar uses the Yaru icon theme (`icon_theme Yaru` in the bar's block of `FILE:~/.config/sway/config`): `PACKAGE:udiskie`'s icon isn't in the default theme, and showed as a sad face. In sway's config a comment must be on a line of its own; after a setting, it breaks the setting.

`PACKAGE:update-notifier`'s Livepatch icon is hidden (`gsettings set com.ubuntu.update-notifier show-livepatch-status-icon false`).

## Where things are

| What | Where |
|---|---|
| The bar's settings | `FILE:~/.config/sway/config` (the `bar { … }` block) |
| `SCRIPT:status.sh(sh)` | `FILE:~/.config/sway/status.sh` (a copy kept by `APP:chezmoi`: after editing, `chezmoi re-add`) |

## Why it's set up this way

- **`APP:swaybar`, not Waybar** (2026-12-05): enough for now; Waybar shows tray menus on a left click too, and stays an option.
