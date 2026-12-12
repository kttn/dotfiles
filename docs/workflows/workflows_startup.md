---
description: A program that starts once when you log in to sway (`exec login-only`).
order: 5
applies-to: `MACHINE:main`
---

# Adding a startup

Applies to: `MACHINE:main`.

<!-- Made by docs_workflows from workflows.yaml: edit workflows.yaml, then run docs_workflows. -->

## How it works

A program that starts once when you log in to sway (`exec login-only`).

`SCRIPT:new(py)` does the steps marked **new**, then lists the steps marked **you**. What `new startup` needs:

| Input | Meaning |
|---|---|
| `name` | the command to start |
| `description` | what it's for, one line (the comment on the line) |

## How to

**Run:** `new startup <name> <description>` (`new startup --help` lists the steps; `--dry-run` changes nothing).

1. **new** (line): Add `exec login-only <name>   # <description>` to `FILE:~/.config/sway/config` (`DOC:login_startup`([../login/login_startup.md](../login/login_startup.md)))
2. **new** (check): Check the config with `sway -C` (no output means no errors)
3. **you** (start): Log out and in (or start it once by hand) to start it
4. **you** (docs): Add or update the docs page for the area it belongs to (same page shape), then `docs_workflows` and `docs_index` (`DOC:docs_conventions`([../docs_conventions.md](../docs_conventions.md)))
5. **you** (commit): Commit and push each repo it changed (`REPO:scripts`, `REPO:dotfiles`)

## Where things are

| Touched | By step |
|---|---|
| `FILE:~/.config/sway/config` | line |
| `FOLDER:docs` (`REPO:dotfiles`) | docs |
| `REPO:scripts` | commit |
| `REPO:dotfiles` | commit |

## When something goes wrong

- **`new` stops with a message:** it stops at the first step that fails and names it; the steps before it are done. Fix the cause, then do the remaining steps by hand from the list above.

## Why it's set up this way

- **One map for every kind of change** (2026-12-12, Q122-Q124): every place a change touches is listed once, in `FILE:docs/workflows/workflows.yaml`; `SCRIPT:new(py)`, these pages and the AI all read the same map, so nothing is forgotten.
