---
description: The shell files on `MACHINE:main`: which file holds env vars, aliases and functions, which programs read each, and PATH.
order: 1
applies-to: `MACHINE:main`
---

# The shell files

Applies to: `MACHINE:main`.

## How it works

The shell is bash. Its files are in `FOLDER:$SHELL_CONFIG_DIR` (`~/.config/shell-config`), kept by `APP:chezmoi`:

| File | Holds | Read by |
|---|---|---|
| `FILE:$SHELL_CONFIG_DIR/env` | every env var and every PATH setting; no secrets; plain `sh`, safe to load more than once | `FILE:~/.profile` (so sway and everything it starts), `FILE:~/.bashrc` (terminals), `SERVICE:run-job@.service` (the timers) |
| `FILE:$SHELL_CONFIG_DIR/aliases` | aliases and shell options | terminals only (`FILE:~/.bashrc`) |
| `FILE:$SHELL_CONFIG_DIR/functions` | shell functions | terminals only (`FILE:~/.bashrc`) |

`FILE:~/.profile` sources `FILE:~/.bashrc` (when in bash), then loads `env`. `FILE:~/.bashrc` is Ubuntu's file (`FILE:~/.bashrc` stops at once outside a terminal), plus nvm's loader, then loads `env`, `aliases` and `functions`. So **env vars exist everywhere** (sway, its keys, jobs); **aliases and functions exist only in terminals**: a script or a sway key can't use them.

**One env var per shared location** (agreed 2026-12-12): every location used by more than one thing has one env var in `env`, and the rest build on it (e.g. `ENV:$SECOND_BRAIN` is `ENV:$GIT_CONTROLLED/my_notes`). The list and values: `DOC:docs_conventions`([../docs_conventions.md](../docs_conventions.md)).

**Env vars that aren't locations:**

| Env var | Value | What reads it |
|---|---|---|
| `ENV:$EDITOR`, `ENV:$VISUAL` | `nvim` | programs that open an editor (`git commit`, `crontab -e`, `sudoedit`) |
| `ENV:$JAVA_HOME` | `/usr/lib/jvm/java-21-openjdk-amd64` | Java programs |
| `ENV:$REPORT_EMAIL` | your email address | `SCRIPT:run-job(sh)` and `SCRIPT:report_health(py)`, where the emails go |

**Every alias and function:** `DOC:shell_aliases-and-functions`([shell_aliases-and-functions.md](shell_aliases-and-functions.md)).

**PATH** (all set in `env`): `FOLDER:$HOME_SCRIPTS/bin` first, then `FOLDER:~/.local/bin`, `FOLDER:~/.cargo/bin`, `FOLDER:~/go/bin`, the system folders. `env` adds a folder only if missing and drops repeats, so each folder appears once. Commands are found through PATH, never through env vars holding a script's path.

## How to

**Add an env var:** add `export NAME="value"   # what it is` to `FILE:$SHELL_CONFIG_DIR/env` (capitals, digits and `_` only), commit `REPO:dotfiles`. Terminals opened after that have it; sway and its keys get it at the next login.

**Add an alias or function:** add the alias or function to `aliases` or `functions`; `ALIAS:so` reloads `FILE:~/.bashrc` in the current terminal. (`aliases` is a copy in `APP:chezmoi`: after editing, `chezmoi re-add ~/.config/shell-config/aliases`.)

**See an env var:** `echo "$NAME"`; where the variable is set: `grep -n NAME ~/.config/shell-config/env`.

## Where things are

| What | Where |
|---|---|
| The shell files | `FOLDER:$SHELL_CONFIG_DIR` (in `REPO:dotfiles`) |
| `FILE:~/.profile`, `FILE:~/.bashrc` | home (in `REPO:dotfiles`) |

## When something goes wrong

- **A removed variable is still set:** reloading `FILE:~/.bashrc` doesn't unset the variable; open a new terminal.
- **A `APP:tmux` pane doesn't see a change:** panes keep the `APP:tmux` server's env; open a new `APP:foot` window, or `tmux set-environment -g -u NAME`.
- **A script doesn't see a variable:** a script sees only exported variables (`export NAME=...`).

## Why it's set up this way

- **`env` read by everything** (2026-12-02): before, sway's keys and the jobs lacked PATH and env vars that terminals had.
- **No `FILE:~/.bash_profile`:** bash would read `FILE:~/.bash_profile` instead of `FILE:~/.profile`, and the env vars would be missing.
