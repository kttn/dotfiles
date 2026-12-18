---
description: `APP:tmux` on `MACHINE:main`: the prefix and settings, and how sessions are saved and come back after a log-out or restart.
order: 1
applies-to: `MACHINE:main`
---

# tmux

Applies to: `MACHINE:main`.

## How it works

`APP:tmux` 3.4, configured in `FILE:~/.tmux.conf` (kept by `APP:chezmoi`):
- the prefix is **Alt+a**;
- mouse on; windows and panes numbered from 1, renumbered when one closes; scrollback 50 000 lines;
- vi keys in copy mode, copying to the system clipboard (`if-shell` picks `wl-copy` under sway, `xclip -selection clipboard` under X11);
- prefix r reloads `FILE:~/.tmux.conf`.

**Sessions come back:** `APP:tpm` (tmux's plugin manager) installs two plugins:
- `APP:tmux-resurrect` saves every session, window and pane (prefix Ctrl+s) and restores the saved sessions (prefix Ctrl+r);
- `APP:tmux-continuum` saves every 15 minutes and restores when `APP:tmux` starts.

`APP:nvim` windows come back through `APP:vim-obsession` sessions (`Space s s` in `APP:nvim`).

**`SCRIPT:work(sh)`** opens the session `work`, or returns to the session `work` if that session is already running (it was `main` until 2026-12-14).

## How to

**See every tmux key:** `ALIAS:tmux_help`.

**Save now / restore now:** prefix Ctrl+s / prefix Ctrl+r.

## Where things are

| What | Where |
|---|---|
| The config | `FILE:~/.tmux.conf` (in `REPO:dotfiles`) |
| The plugins | `FOLDER:~/.tmux/plugins` |

## When something goes wrong

- **A pane doesn't see a new env var:** panes keep the `APP:tmux` server's env (`DOC:shell_files`([../shell/shell_files.md](../shell/shell_files.md))).
