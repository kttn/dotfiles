---
description: Taking something out of use: archived first, every reference found, then removed.
order: 8
applies-to: `MACHINE:main`
---

# Retiring something

Applies to: `MACHINE:main`.

<!-- Made by docs_workflows from workflows.yaml: edit workflows.yaml, then run docs_workflows. -->

## How it works

Taking something out of use: archived first, every reference found, then removed.

`SCRIPT:new(py)` does the steps marked **new**, then lists the steps marked **you**. What `new retire` needs:

| Input | Meaning |
|---|---|
| `name` | the file or folder to retire (not a secret: `new retire` refuses files in `FOLDER:$SECRETS_DIR`; see `remove` under `new secret --help`) |

## How to

**Run:** `new retire <name>` (`new retire --help` lists the steps; `--dry-run` changes nothing).

1. **new** (archive): Archive it to ~/archive/<stamp>_<name>.tar.gz and check the archive holds every file (`DOC:backups_archive`([../backups/backups_archive.md](../backups/backups_archive.md)))
2. **new** (refs): List everything that still refers to it (scripts, configs, sway, timers, docs, cheat sheets)
3. **you** (unhook): Remove or change each reference: its bin link, sway key or startup line, timer (then install-timers), cheat-sheet line, docs (retired things leave the docs)
4. **you** (remove): Delete it once nothing refers to it
5. **you** (commit): Commit and push each repo it changed (`REPO:scripts`, `REPO:dotfiles`)

## Where things are

| Touched | By step |
|---|---|
| `FOLDER:$ARCHIVE` | archive |
| `REPO:scripts` | unhook, commit |
| `REPO:dotfiles` | unhook, commit |

## When something goes wrong

- **`new` stops with a message:** it stops at the first step that fails and names it; the steps before it are done. Fix the cause, then do the remaining steps by hand from the list above.

## Why it's set up this way

- **One map for every kind of change** (2026-12-12, Q122-Q124): every place a change touches is listed once, in `FILE:docs/workflows/workflows.yaml`; `SCRIPT:new(py)`, these pages and the AI all read the same map, so nothing is forgotten.
