---
description: A password or token a program needs: a file in `FOLDER:$SECRETS_DIR`, readable only by you, with its value kept in `APP:keepassxc`.
order: 4
applies-to: `MACHINE:main`
---

# Adding a secret

Applies to: `MACHINE:main`.

<!-- Made by docs_workflows from workflows.yaml: edit workflows.yaml, then run docs_workflows. -->

## How it works

A password or token a program needs: a file in `FOLDER:$SECRETS_DIR`, readable only by you, with its value kept in `APP:keepassxc`.

`SCRIPT:new(py)` does the steps marked **new**, then lists the steps marked **you**. What `new secret` needs:

| Input | Meaning |
|---|---|
| `name` | short name; the file is secrets_<name> |

## How to

**Run:** `new secret <name>` (`new secret --help` lists the steps; `--dry-run` changes nothing).

1. **new** (file): Make the empty file $SECRETS_DIR/secrets_<name>, mode 600 (`SCRIPT:new(py)` never sees or writes the value) (`DOC:secrets_where`([../secrets/secrets_where.md](../secrets/secrets_where.md)))
2. **you** (keepass): Put the value in `APP:keepassxc` first
3. **you** (value): Open the file in `APP:nvim` (`KEY:Super+c`, type `secret`) and paste the value in (`DOC:secrets_handling`([../secrets/secrets_handling.md](../secrets/secrets_handling.md)))
4. **you** (read): Have the program read the file when it needs the value; never copy the value into a script, config, env var or URL
5. **you** (table): Add a row for it to the table in docs/secrets/secrets_where.md
6. **you** (remove): Later, to remove it: revoke it at the service, delete its `APP:keepassxc` entry, `shred -u $SECRETS_DIR/secrets_<name>`, remove its row in the table (never archive a secret) (`DOC:secrets_where`([../secrets/secrets_where.md](../secrets/secrets_where.md)))
7. **you** (commit): Commit and push each repo it changed (`REPO:scripts`, `REPO:dotfiles`)

## Where things are

| Touched | By step |
|---|---|
| `FILE:$SECRETS_DIR/secrets_<name>` | file, value, remove |
| `APP:keepassxc` | keepass, remove |
| `FILE:docs/secrets/secrets_where.md` | table |
| `REPO:scripts` | commit |
| `REPO:dotfiles` | commit |

## When something goes wrong

- **`new` stops with a message:** it stops at the first step that fails and names it; the steps before it are done. Fix the cause, then do the remaining steps by hand from the list above.

## Why it's set up this way

- **One map for every kind of change** (2026-12-12, Q122-Q124): every place a change touches is listed once, in `FILE:docs/workflows/workflows.yaml`; `SCRIPT:new(py)`, these pages and the AI all read the same map, so nothing is forgotten.
