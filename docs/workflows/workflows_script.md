---
description: A new command: a bash or Python script in `REPO:scripts`, on PATH through scripts/bin.
order: 1
applies-to: `MACHINE:main`
---

# Adding a script

Applies to: `MACHINE:main`.

<!-- Made by docs_workflows from workflows.yaml: edit workflows.yaml, then run docs_workflows. -->

## How it works

A new command: a bash or Python script in `REPO:scripts`, on PATH through scripts/bin.

`SCRIPT:new(py)` does the steps marked **new**, then lists the steps marked **you**. What `new script` needs:

| Input | Meaning |
|---|---|
| `name` | the command, lowercase; _ narrows (category_item), - is a space (`PRINCIPLE:underscore-narrows-hyphen-is-a-space`) |
| `description` | what it does, one line |
| `type` | bash (default) or python (--python) |
| `folder` | where it goes in `REPO:scripts` (--folder; default from the category: backup_photos -> backups/photos) |

## How to

**Run:** `new script <name> <description>` (`new script --help` lists the steps; `--dry-run` changes nothing).

1. **new** (check-name): Check the name: allowed characters, not already a command, not already in scripts/bin
2. **new** (file): Make <folder>/<name> from the bash or python template, executable
3. **new** (readme): Make <folder>/README.md from the template (if the folder has none)
4. **new** (link): Link `FILE:$HOME_SCRIPTS/bin/<name>` to it, so it's on PATH
5. **new** (list): Rebuild the command list (`list-commands`)
6. **you** (write): Write the script
7. **you** (key): Add a key for it if wanted: a `bindsym <key> exec <command>` line in `FILE:~/.config/sway/config`; check with `sway -C`; reload (`KEY:Super+Shift+c`) (`DOC:sway_keys`([../sway/sway_keys.md](../sway/sway_keys.md)))
8. **you** (cheatsheet): Add a line for it to the right cheat sheet in `FOLDER:$CHEATSHEETS` (a new sway key goes in sway.md, marked *(added)*) (`DOC:sway_keys`([../sway/sway_keys.md](../sway/sway_keys.md)))
9. **you** (readme): Fill in its README: what it does, how to use it, where things are, why
10. **you** (docs): Add or update the docs page for the area it belongs to (same page shape), then `docs_workflows` and `docs_index` (`DOC:docs_conventions`([../docs_conventions.md](../docs_conventions.md)))
11. **you** (commit): Commit and push each repo it changed (`REPO:scripts`, `REPO:dotfiles`)

## Where things are

| Touched | By step |
|---|---|
| `FOLDER:$HOME_SCRIPTS/bin` | check-name |
| `FILE:$HOME_SCRIPTS/<folder>/<name>` | file, write |
| `FILE:$HOME_SCRIPTS/<folder>/README.md` | readme |
| `FILE:$HOME_SCRIPTS/bin/<name>` | link |
| `SCRIPT:list-commands(sh)` | list |
| `FILE:~/.config/sway/config` | key |
| `FOLDER:$CHEATSHEETS` | cheatsheet |
| `FILE:<folder>/README.md` | readme |
| `FOLDER:docs` (`REPO:dotfiles`) | docs |
| `REPO:scripts` | commit |
| `REPO:dotfiles` | commit |

## When something goes wrong

- **`new` stops with a message:** it stops at the first step that fails and names it; the steps before it are done. Fix the cause, then do the remaining steps by hand from the list above.

## Why it's set up this way

- **One map for every kind of change** (2026-12-12, Q122-Q124): every place a change touches is listed once, in `FILE:docs/workflows/workflows.yaml`; `SCRIPT:new(py)`, these pages and the AI all read the same map, so nothing is forgotten.
