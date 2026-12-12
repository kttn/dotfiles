---
description: Working in a terminal on `MACHINE:main`: history, vi keys, fzf, zoxide, and the aliases worth knowing.
order: 2
applies-to: `MACHINE:main`
---

# In the terminal

Applies to: `MACHINE:main`.

## How it works

**History:** kept in `FILE:~/.local/state/bash/history` (not `FILE:~/.bash_history`, which a bash started without the config would cut to 500 lines): up to a million lines, each with its date and time, written as each command runs. Repeated commands and commands starting with a space aren't saved. In each terminal Up shows that terminal's commands; a new terminal sees every terminal's.

**Options:** `set -o vi` (vi keys on the command line; before pasting in normal mode press i, or the start of the paste is lost) and `noclobber` (`>` won't overwrite a file; use `>|`).

**`APP:fzf` keys:** Ctrl+T picks files, Alt+C goes into a folder below, Ctrl+R searches history.

**`APP:zoxide`:** `z <name>` jumps to a folder you use often; `zi` picks from a list.

**Aliases worth knowing:**

| Alias | Does |
|---|---|
| `ALIAS:v` | `APP:nvim` |
| `ALIAS:cm` | `APP:chezmoi` |
| `ALIAS:s`, `ALIAS:sb`, `ALIAS:l` | go to `ENV:$HOME_SCRIPTS`, `ENV:$SECOND_BRAIN`, `ENV:$JOB_LOGS` |
| `ALIAS:so` | reload `FILE:~/.bashrc` |
| `ALIAS:a` | open `FILE:$SHELL_CONFIG_DIR/aliases` |
| `ALIAS:ct` | `SCRIPT:timers(sh)` |
| `ALIAS:back` | open the `APP:clonezilla` log |
| `ALIAS:relog` | log out |
| `ALIAS:sway_help`, `ALIAS:tmux_help` | the cheat sheets |

The full list: `FILE:$SHELL_CONFIG_DIR/aliases` (`ALIAS:a`).

## Where things are

| What | Where |
|---|---|
| History | `FILE:~/.local/state/bash/history` |
| Aliases, options | `FILE:$SHELL_CONFIG_DIR/aliases` |

## Why it's set up this way

- **History in its own file, written at once** (2026-12-02): any bash started without the config cut `FILE:~/.bash_history` to 500 lines; writing each command at once means a closed or crashed terminal loses nothing.
