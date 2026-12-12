---
description: A config file chezmoi keeps in `REPO:dotfiles` (as a link, or a copy for private or executable files).
order: 3
applies-to: `MACHINE:main`
---

# Adding a config

Applies to: `MACHINE:main`.

<!-- Made by docs_workflows from workflows.yaml: edit workflows.yaml, then run docs_workflows. -->

## How it works

A config file chezmoi keeps in `REPO:dotfiles` (as a link, or a copy for private or executable files).

`SCRIPT:new(py)` does the steps marked **new**, then lists the steps marked **you**. What `new config` needs:

| Input | Meaning |
|---|---|
| `name` | the file's path in home, e.g. ~/.config/foo/config |

## How to

**Run:** `new config <name>` (`new config --help` lists the steps; `--dry-run` changes nothing).

1. **new** (add): `chezmoi add <name>`: copies it into `REPO:dotfiles` and makes <name> a link to it (`DOC:configs_chezmoi`([../configs/configs_chezmoi.md](../configs/configs_chezmoi.md)))
2. **you** (copy-note): If chezmoi kept it as a copy (private or executable files), edits need `chezmoi re-add <name>` afterwards
3. **you** (docs): Add or update the docs page for the area it belongs to (same page shape), then `docs_workflows` and `docs_index` (`DOC:docs_conventions`([../docs_conventions.md](../docs_conventions.md)))
4. **you** (commit): Commit and push each repo it changed (`REPO:scripts`, `REPO:dotfiles`)

## Where things are

| Touched | By step |
|---|---|
| `REPO:dotfiles` | add, copy-note, commit |
| `FILE:<name>` | add |
| `FOLDER:docs` (`REPO:dotfiles`) | docs |
| `REPO:scripts` | commit |

## When something goes wrong

- **`new` stops with a message:** it stops at the first step that fails and names it; the steps before it are done. Fix the cause, then do the remaining steps by hand from the list above.

## Why it's set up this way

- **One map for every kind of change** (2026-12-12, Q122-Q124): every place a change touches is listed once, in `FILE:docs/workflows/workflows.yaml`; `SCRIPT:new(py)`, these pages and the AI all read the same map, so nothing is forgotten.
