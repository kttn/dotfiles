---
description: The three kinds of machine setup: `full` (dotfiles plus everything `SCRIPT:install.sh(sh)` installs), `server` (dotfiles plus the terminal toolkit) and `configs` (dotfiles only), chosen once at `chezmoi init`.
order: 2
applies-to: every `MACHINE:`
---

# Profiles

Applies to: every `MACHINE:`.

## How it works

| Profile | Gets | For |
|---|---|---|
| `full` | every config file, then everything `SCRIPT:install.sh(sh)` installs | `MACHINE:main`, or a machine of yours |
| `server` | the config files a server needs (`FILE:.chezmoiignore` skips the desktop ones by hostname), then only the terminal toolkit: the `apt` step with `FILE:install/apt-base.txt` only, and the `tools` step's `APP:nvim`, `APP:uv` and `APP:tmux`'s plugins | `MACHINE:backup-server` (since 2026-12-15, Q141), so its command line matches `MACHINE:main`'s |
| `configs` | every config file; nothing installed (`SCRIPT:install.sh(sh)` stops at once) | a borrowed machine |

`chezmoi init` asks which profile the first time, from `FILE:.chezmoi.toml.tmpl` in `REPO:dotfiles`, and writes the answer into `FILE:~/.config/chezmoi/chezmoi.toml` (`profile = "full"`). After that `chezmoi init` doesn't ask again. To answer without the question (e.g. in a script): `chezmoi init --promptChoice 'Machine profile (full: dotfiles and install.sh; configs: dotfiles only)=full'` (the text before `=` must be the question exactly).

**Machine differences** are chosen by the machine's hostname (`.chezmoi.hostname`): `FILE:.chezmoiignore` skips the desktop configs on `MACHINE:backup-server`, and `FILE:~/.bashrc` loads `FILE:~/.config/shell-config/host-<hostname>` if there is one (`DOC:configs_chezmoi`([../configs/configs_chezmoi.md](../configs/configs_chezmoi.md))).

## How to

**See this machine's profile:** `chezmoi execute-template '{{ .profile }}'`.

**Change it:** edit `profile` in `FILE:~/.config/chezmoi/chezmoi.toml`.

## Where things are

| What | Where |
|---|---|
| The question and the settings template | `FILE:.chezmoi.toml.tmpl` in `REPO:dotfiles` |
| This machine's answer | `FILE:~/.config/chezmoi/chezmoi.toml` |

## Why it's set up this way

- **Two profiles** (2026-12-12): the configs are wanted everywhere; the installs only on your own machines.
- **A third, `server`** (2026-12-15, Q141): the same command-line tools on both machines, from the same lists, so a tool added to `FILE:install/apt-base.txt` reaches both; the desktop stays on `MACHINE:main`.
