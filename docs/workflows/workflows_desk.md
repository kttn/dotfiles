---
description: A sway desk: a workspace that opens a set of programs for one kind of work, started by desk_<name>.
order: 6
applies-to: `MACHINE:main`
---

# Adding a desk

Applies to: `MACHINE:main`.

<!-- Made by docs_workflows from workflows.yaml: edit workflows.yaml, then run docs_workflows. -->

## How it works

A sway desk: a workspace that opens a set of programs for one kind of work, started by desk_<name>.

`SCRIPT:new(py)` does the steps marked **new**, then lists the steps marked **you**. What `new desk` needs:

| Input | Meaning |
|---|---|
| `name` | the desk's name; the command is desk_<name> |

## How to

**Run:** `new desk <name>` (`new desk --help` lists the steps; `--dry-run` changes nothing).

1. **you** (copy): Copy `FOLDER:$HOME_SCRIPTS/desks/sicp` to desks/<name> as a starting point (desk_<name>, its README) (`DOC:sway_workspaces-and-desks`([../sway/sway_workspaces-and-desks.md](../sway/sway_workspaces-and-desks.md)))
2. **you** (profile): If it opens `APP:firefox`: its own `APP:firefox` profile and app_id, so sway can place the window
3. **you** (link): Link `FILE:$HOME_SCRIPTS/bin/desk_<name>` to it; run `list-commands`
4. **you** (key): Add a key for it if wanted: a `bindsym <key> exec <command>` line in `FILE:~/.config/sway/config`; check with `sway -C`; reload (`KEY:Super+Shift+c`) (`DOC:sway_keys`([../sway/sway_keys.md](../sway/sway_keys.md)))
5. **you** (cheatsheet): Add a line for it to the right cheat sheet in `FOLDER:$CHEATSHEETS` (a new sway key goes in sway.md, marked *(added)*) (`DOC:sway_keys`([../sway/sway_keys.md](../sway/sway_keys.md)))
6. **you** (readme): Fill in its README: what it does, how to use it, where things are, why
7. **you** (docs): Add or update the docs page for the area it belongs to (same page shape), then `docs_workflows` and `docs_index` (`DOC:docs_conventions`([../docs_conventions.md](../docs_conventions.md)))
8. **you** (commit): Commit and push each repo it changed (`REPO:scripts`, `REPO:dotfiles`)

## Where things are

| Touched | By step |
|---|---|
| `FOLDER:$HOME_SCRIPTS/desks/<name>` | copy |
| `APP:firefox` | profile |
| `FILE:$HOME_SCRIPTS/bin/desk_<name>` | link |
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
