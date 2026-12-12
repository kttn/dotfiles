---
description: The two kinds of machine setup: `configs` (dotfiles only) and `full` (dotfiles plus `SCRIPT:install.sh(sh)`), chosen once at `chezmoi init`.
order: 2
applies-to: every `MACHINE:`
---

# Profiles

Applies to: every `MACHINE:`.

## How it works

| Profile | Gets | For |
|---|---|---|
| `full` | every config file, then everything `SCRIPT:install.sh(sh)` installs | `MACHINE:main`, or a machine of yours |
| `configs` | every config file; nothing installed (`SCRIPT:install.sh(sh)` stops at once) | a borrowed machine, or a server |

`chezmoi init` asks which profile the first time, from `FILE:.chezmoi.toml.tmpl` in `REPO:dotfiles`, and writes the answer into `FILE:~/.config/chezmoi/chezmoi.toml` (`profile = "full"`). After that `chezmoi init` doesn't ask again. To answer without the question (e.g. in a script): `chezmoi init --promptChoice 'Machine profile (full: dotfiles and install.sh; configs: dotfiles only)=full'` (the text before `=` must be the question exactly).

**Machine differences** (screens, the tablet, shell lines for one machine) will be chosen by the machine's hostname, in `APP:chezmoi` templates (`.chezmoi.hostname`); none are needed yet.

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
