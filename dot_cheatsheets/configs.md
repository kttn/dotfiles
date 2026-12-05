# Config quick reference

Drop in `~/.cheatsheets/configs.md`. View with `cheat configs` or the picker.
`conf <name>` opens these once they're in the `CONFS` array in `~/.bashrc`.

## Where each config lives and how to apply a change

| `conf` name | Path | Apply the change |
|---|---|---|
| bash | `~/.bashrc` | `source ~/.bashrc` |
| tmux | `~/.tmux.conf` | `tmux source-file ~/.tmux.conf` (or `prefix r` if bound). Prefix changes need a detach and reattach |
| nvim | `~/.config/nvim/` | restart nvim |
| sway | `~/.config/sway/config` | `sway -C` to check, then `Super+Shift+c` |
| (sway bar) | `~/.config/sway/status.sh` | `Super+Shift+c` |
| foot | `~/.config/foot/foot.ini` | open a new foot window |
| i3 | `~/.config/i3/config` | `Mod+Shift+r` inside an i3 session |
| chezmoi | `~/.config/chezmoi/chezmoi.toml` | takes effect on the next chezmoi command |
| cheatsheets | `~/.cheatsheets/` | nothing to apply |
| gdm (system) | `/etc/gdm3/custom.conf` | `sudoedit`, then reboot. Not tracked by chezmoi |

## Sway: what needs what

| Change | Needs |
|---|---|
| keybindings, `input`, `output`, `for_window`, `bar` | reload (`Super+Shift+c`) |
| `exec` lines (mako, gammastep, nm-applet, copyq) | log out and back in (reload doesn't re-run them) |
| group changes (like `video`) | log out and back in; tmux needs `tmux kill-server` too |
| new binary on PATH | log out and back in |

## Handy Sway commands

```
sway -C                          # validate config (silence = OK)
swaymsg reload                   # reload from a terminal
swaymsg -t get_inputs            # input device names
swaymsg -t get_outputs           # monitor names
wev                              # show key names (run in a fresh foot window)
```

## Things to remember

- Run Sway commands from a fresh foot window, not an old tmux pane (stale `WAYLAND_DISPLAY`).
- foot is built from source: `~/src/foot`, binary `~/.local/bin/foot`. Update with `git pull && ninja -C build && ninja -C build install`.
- Night mode is `exec gammastep -O 3500` in the Sway config.
- GNOME panels: `env XDG_CURRENT_DESKTOP=GNOME gnome-control-center <panel>`.
- Keep `inventory.md` current. Edit it in place here, and let chezmoi track the folder.
