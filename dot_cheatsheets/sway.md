# Sway Cheatsheet

**Modifier = `Super`** (the Windows key, called `$mod` in the config).
Unlike tmux there is no prefix: hold `Super` and press the key. In the tables below, "mod" means `Super`.
Bindings marked *(added)* are ours, not Sway's defaults. Ones marked *(if added)* only exist if you put the line in your config.

---

## Starting and leaving Sway

| What you want | How |
|---|---|
| Start Sway | Pick **Sway** from the gear menu at the login screen |
| Log out | `mod+Shift+e`, then y (n or Esc cancels) *(added)* |
| Log out from a terminal | `relog` or `swaymsg exit` |
| Lock the screen | `mod+Ctrl+l` *(added)* |
| Suspend | `systemctl suspend` |
| Reboot / power off | `systemctl reboot` / `systemctl poweroff` |
| Fall back to a text console | `Ctrl+Alt+F3` (back to graphics: `Ctrl+Alt+F1` or `F2`) |
| Run Sway by hand to see errors | From a TTY: `sway` |

> **Closing a window is not quitting Sway.** `mod+Shift+q` only closes the focused window.

---

## Launching and closing

| Keys | Action |
|---|---|
| `mod+Return` | Open a terminal (foot) |
| `mod+d` | App launcher (fuzzel) |
| `mod+Shift+q` | Close the focused window |
| `mod+c` | Pick a config, script, job or doc and open it (`config-launcher`) *(added)* |
| `mod+t` | Scheduled jobs: list, what each does, next and last run; open, run now (`timers`) *(added)* |
| `mod+Shift+t` | Timeshift (password window, then Timeshift; `timeshift-open`) *(added)* |
| `mod+/` | Cheat sheet picker *(added)* |
| `mod+i` | GNOME Settings *(added)* |
| `mod+p` | KDE Connect, the phone link *(added)* |
| `mod+Shift+r` | Run what the AI prepared (`ai_run`) *(added)* |
| `mod+Ctrl+r` | Small things to remember (`~/remember.md`) *(added)* |
| `mod+n` | Test sway (`sway-test`) *(added)* |
| `mod+Escape` | Keys back from passthrough *(added)* |
| `mod+Shift+w` / `mod+Shift+b` | GNOME Wi-Fi / Bluetooth panels *(if added)* |

---

## Focus and moving windows

| Keys | Action |
|---|---|
| `mod+h` `j` `k` `l` | Focus left / down / up / right |
| `mod+arrows` | Same, with arrow keys |
| `mod+Shift+h` `j` `k` `l` | Move the window left / down / up / right |
| `mod+Shift+arrows` | Same, with arrow keys |
| `mod+a` | Focus the parent container |
| `mod+space` | Swap focus between tiled and floating windows |

---

## Workspaces

| Keys | Action |
|---|---|
| `mod+1`-`9`, `mod+0` | Go to workspace 1-9, and 10 |
| `mod+Shift+1`-`9`, `mod+Shift+0` | Send the window to that workspace |
| `mod+Tab` | Flip back to the previous workspace *(added)* |

Workspaces appear when you use them and vanish when empty. You can name them in the config instead of numbering them.

---

## Layouts

| Keys | Action |
|---|---|
| `mod+b` | Next window splits **horizontally** (side by side) |
| `mod+v` | Next window splits **vertically** (stacked) |
| `mod+e` | Toggle split direction |
| `mod+s` | Stacking layout (title bars stacked) |
| `mod+w` | Tabbed layout |
| `mod+f` | Fullscreen / unfullscreen |
| `mod+Shift+space` | Toggle floating |

Press the split key *before* opening the new window. It sets how the next one is placed.

### Resize

| Keys | Action |
|---|---|
| `mod+r` | Enter resize mode |
| `h` `j` `k` `l` or arrows (in resize mode) | Shrink width / grow height / shrink height / grow width, 10px |
| `Enter` or `Esc` | Leave resize mode |
| `mod` + right-drag | Resize with the mouse |

### Floating windows and mouse

| Action | How |
|---|---|
| Move a window | `mod` + left-drag |
| Resize a window | `mod` + right-drag |
| Focus | Click it, or hover (focus follows the mouse) |

---

## Scratchpad

| Keys | Action |
|---|---|
| `mod+Shift+minus` | Send the focused window to the scratchpad (hides it) |
| `mod+minus` | Show / hide the scratchpad window (repeat to cycle) |

Good for a notes window or a drop-down terminal. Your `tmux new-session -A -s drop` setup fits here.

---

## Fn keys and hardware

| Key | Action |
|---|---|
| Volume up / down / mute | `pactl` on the default sink *(added)* |
| Mic mute | `pactl` on the default source *(added)* |
| Brightness up / down | `brightnessctl` in 5% steps *(added)* |
| `Print` | Select an area, copy it to the clipboard and save it in `~/Pictures/SwayScreenshots` *(added)* |
| `Shift+Print` | Whole screen to the clipboard and saved in `~/Pictures/SwayScreenshots` *(added)* |
| `Ctrl+Alt+s` | Type a stamp (YYYYMMDDHHMMSS) into the focused window (`copy-stamp`) *(added)* |
| `mod+Shift+t` | Toggle the trackpad *(if added)* |

Brightness needs your user in the `video` group (log out and back in after adding it).
To find a key's name: `wev` in a fresh foot window.

---

## Clipboard and selection

| Keys | Action |
|---|---|
| `Ctrl+Shift+C` / `Ctrl+Shift+V` | Copy / paste in foot |
| Highlight with the mouse, then middle-click | Primary selection paste |
| `echo hi \| wl-copy` / `wl-paste` | Clipboard from the shell |
| `Shift` + drag in tmux (mouse on) | Use foot's own selection |

- Highlighting fills the **primary selection**, not the clipboard. `Ctrl+Shift+C` is the real copy.
- tmux needs `set -g copy-command 'wl-copy'` for its copies to reach the clipboard.
- CopyQ runs through XWayland: `env QT_QPA_PLATFORM=xcb copyq`.

---

## Config: edit, check, reload

| Command | Action |
|---|---|
| `config-launcher sway` (or `mod+c`) | Open `~/.config/sway/config` |
| `sway -C` | Validate the config (silence = fine) |
| `mod+Shift+c` | Reload the config |
| `swaymsg reload` | Reload from a terminal |

### What needs what

| Change | Needs |
|---|---|
| `bindsym`, `input`, `output`, `for_window`, `bar`, `set` | Reload |
| `exec` lines (mako, gammastep, nm-applet, copyq) | Log out and back in (`relog`); `sway-test` can't try them |
| New group membership (like `video`) | Log out and back in, then `tmux kill-server` for tmux |
| A new program on `PATH` | Log out and back in, or use the full path |

---

## swaymsg (control Sway from a terminal)

```bash
swaymsg -t get_tree                  # every window
swaymsg -t get_workspaces            # workspaces
swaymsg -t get_inputs                # input device names
swaymsg -t get_outputs               # monitor names
swaymsg exec 'gammastep -O 3000'     # start a program under Sway
swaymsg workspace 3                  # jump to a workspace
swaymsg output eDP-1 scale 1.25      # scale the built-in display
swaymsg reload                       # reload config
```

Run these in a fresh foot window, not an old tmux pane (stale `WAYLAND_DISPLAY`).

---

## Inputs and outputs

```
input type:touchpad {
    events disabled              # trackpad off
}
input type:keyboard {
    xkb_layout us
    repeat_delay 400
    repeat_rate 25
}
output * bg /home/nick/Pictures/Wallpapers/Firefox_wallpaper.png fill
output eDP-1 scale 1.25          # bigger everything
```

Background modes: `fill` (crop to cover), `fit` (letterbox), `stretch`, `center`.

---

## Startup programs (`exec`)

```
exec login-only mako                   # notifications
exec login-only /usr/lib/policykit-1-gnome/polkit-gnome-authentication-agent-1   # password window (Timeshift...)
exec login-only update-notifier         # update notices
exec login-only gsd-disk-utility-notify # a disk is failing (/usr/libexec)
exec login-only gsd-housekeeping        # low disk space; trash and temp clean-up (/usr/libexec)
exec login-only gsd-datetime            # automatic time zone (/usr/libexec)
exec login-only udiskie --tray          # USB drives mount when plugged in
exec login-only nm-applet --indicator  # network tray icon
exec login-only env QT_QPA_PLATFORM=xcb copyq   # clipboard history
exec login-only gammastep -O 3000      # night mode
exec login-only swayidle -w ...        # auto-lock and screen off
exec login-only keepassxc              # password manager, in the tray
exec login-only kdeconnect-indicator   # phone link, in the tray
exec login-only firefox                # on workspace 2 (assign rule)
```

Every startup line goes through `login-only`, so `sway-test` (`mod+n`) doesn't start second copies (`principles.md`, "Sway startup lines").

### Night mode

| Value | Look |
|---|---|
| 6500 | Neutral |
| 4500 | Slightly warm |
| 3500 | Warm |
| 3000 | Clearly yellow |
| 2500 | Strongly orange |

Change it live: `pkill gammastep; swaymsg exec 'gammastep -O 3000'`. Reset: `gammastep -x`.

---

## Status bar

The bar block runs `~/.config/sway/status.sh`, which prints battery, volume, and the clock.

| Change | How |
|---|---|
| Faster refresh | Change `sleep` in `status.sh` (1 second is fine) |
| Switch to waybar | Remove the `bar { }` block, add `exec waybar` |

---

## GNOME apps under Sway

```bash
env XDG_CURRENT_DESKTOP=GNOME gnome-control-center wifi
env XDG_CURRENT_DESKTOP=GNOME gnome-control-center bluetooth
```

Ordinary GNOME apps (Files, Text Editor, Settings panels) work. GNOME Shell extensions, the top bar, and GNOME's own notification and shortcut settings don't.

---

## Troubleshooting

| Problem | Fix |
|---|---|
| Error message at the top after a reload | Run `sway -C` and click the message for the line number |
| `swaymsg` or `sway -C` can't connect | Use a fresh foot window, not an old tmux pane |
| A key does nothing | `wev` to see its name. Check for a duplicate `bindsym` |
| Binding added but ignored | You need to reload (`mod+Shift+c`) |
| `exec` program didn't start at login | Check typos (we had `-0` instead of `-O`). `pgrep -a name` |
| Brightness command asks for sudo | Add yourself to `video`, then log out and back in |
| Wrong terminal opens | Check `set $term` in the config |
| nvim doubles Enter in foot | Use the newer foot built in `~/.local/bin` |
| Bluetooth panel says no adapter | `rfkill list`, `bluetoothctl list`, `sudo dmesg \| grep -i bluetooth`, try a full power-off |
| Background is plain | The image path in `output * bg` is wrong. `ls` it |
| Tint missing | `pgrep -a gammastep`. Only one `gammastep` line in the config |
| Sway won't start from the login screen | `Ctrl+Alt+F3`, log in, run `sway`, read the error |
| Stuck on a black screen | `Ctrl+Alt+F3`, then `pkill sway` |

---

## Starter config excerpts

```
set $mod Mod4
set $term $HOME/.local/bin/foot
set $menu fuzzel

bindsym $mod+Return exec $term
bindsym $mod+d exec $menu
bindsym $mod+Shift+q kill
bindsym $mod+Shift+c reload
bindsym $mod+Tab workspace back_and_forth
bindsym $mod+Ctrl+l exec swaylock -f -c 000000

bindsym --locked XF86AudioRaiseVolume exec pactl set-sink-volume @DEFAULT_SINK@ +5%
bindsym --locked XF86AudioLowerVolume exec pactl set-sink-volume @DEFAULT_SINK@ -5%
bindsym --locked XF86AudioMute exec pactl set-sink-mute @DEFAULT_SINK@ toggle
bindsym --locked XF86MonBrightnessUp exec brightnessctl set 5%+
bindsym --locked XF86MonBrightnessDown exec brightnessctl set 5%-

bindsym Print exec sh -c 'mkdir -p ~/Pictures/SwayScreenshots && grim -g "$(slurp)" - | tee ~/Pictures/SwayScreenshots/screenshot-$(date +%F-%T).png | wl-copy'
bindsym Shift+Print exec sh -c 'mkdir -p ~/Pictures/SwayScreenshots && grim - | tee ~/Pictures/SwayScreenshots/screenshot-$(date +%F-%T).png | wl-copy'
bindsym $mod+c exec $term -e config-launcher
bindsym $mod+t exec $term -e timers
bindsym $mod+Shift+t exec timeshift-open
bindsym Ctrl+Alt+s exec copy-stamp
```

**Notes:**
- Keep only one `bindsym` per key combination, or Sway reports a duplicate.
- Edit the existing `set $menu` line instead of adding a second one.
- `$term` uses the full path so Sway finds the source-built foot.

---

## Quick workflow

1. `mod+Return`: open a terminal. `mod+d` for apps
2. `mod+b` or `mod+v`, then `mod+Return`: split side by side or stacked
3. `mod+h/j/k/l`: move focus. `mod+Shift+h/j/k/l`: move windows
4. `mod+2`, `mod+Shift+2`: change workspace, or send a window to one
5. `mod+f`: fullscreen the one you're working in
6. `mod+r` then `h/j/k/l`: tidy sizes. `Esc` to leave
7. `mod+Shift+c` after any config edit, and `sway -C` before it
