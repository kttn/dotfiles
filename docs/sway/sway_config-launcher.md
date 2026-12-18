---
description: `KEY:Super+c`: one picker to open any config file, script or doc, start a desk, or launch an app.
order: 3
applies-to: `MACHINE:main`
---

# Super+c: the config launcher

Applies to: `MACHINE:main`.

## How it works

`KEY:Super+c` opens `SCRIPT:config-launcher(sh)` in a terminal window: a list (`APP:fzf`) of everything you might want to open, with a preview on the right. Type to filter; the kind of each entry is part of what you can type (e.g. `doc backups`). Enter opens the entry in `APP:nvim`; Tab marks several (one `APP:nvim` tab each).

The list is built each time from:

| Kind | What's in it | Enter does |
|---|---|---|
| `config` | every file `APP:chezmoi` manages, plus a few extras | opens the file |
| `script` | every command in `FOLDER:$HOME_SCRIPTS/bin` (the real file) | opens the file |
| `job` | the timer and service files in `FOLDER:$HOME_SCRIPTS/jobs/timers` | opens the file |
| `setting` | the settings files (`.conf`, `.txt`) beside each command in `FOLDER:$HOME_SCRIPTS` | opens the file |
| `doc` | each command's README, `COMMANDS.md`, and every page of these docs | opens the file |
| `secret` | every file in `FOLDER:$SECRETS_DIR` | opens the file; the preview never shows a secret |
| `desk` | every `desk_*` command | starts the desk |
| `launch` | a short list of apps (now `SCRIPT:timeshift-open(sh)`) | runs the app in the window, so a password prompt works |

Configs open directly: `APP:chezmoi` keeps them as links into `REPO:dotfiles`, so editing one edits `REPO:dotfiles` (commit there).

## How to

**Open something:** `KEY:Super+c`, type part of the name, Enter.

**From a terminal:** `config-launcher <name>` opens the one match at once; `config-launcher --list` prints the list.

**Add an app to the launch section:** add the app's command to the `launch=( … )` line in `SCRIPT:config-launcher(sh)`, commit `REPO:scripts`.

## Where things are

| What | Where |
|---|---|
| `SCRIPT:config-launcher(sh)` | `FOLDER:$HOME_SCRIPTS/sway/config-launcher` (with its README) |

## Why it's set up this way

- **Built each time, not a kept list** (2026-12-05): a hand-kept list went out of date; now a new config, script or doc shows up by itself.
- **Secrets listed but never previewed** (2026-12-05): easy to find, but not on screen until opened on purpose.
