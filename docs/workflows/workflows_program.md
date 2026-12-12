---
description: An installed program, kept in install.sh's lists so a new machine gets it too.
order: 7
applies-to: `MACHINE:main`
---

# Adding a program

Applies to: `MACHINE:main`.

<!-- Made by docs_workflows from workflows.yaml: edit workflows.yaml, then run docs_workflows. -->

## How it works

An installed program, kept in install.sh's lists so a new machine gets it too.

`SCRIPT:new(py)` does the steps marked **new**, then lists the steps marked **you**. What `new program` needs:

| Input | Meaning |
|---|---|
| `name` | the package, snap or flatpak id |
| `list` | where it goes: apt-base, apt-desktop, apt-dev, apt-extras, snaps or flatpaks (--list) |

## How to

**Run:** `new program <name>` (`new program --help` lists the steps; `--dry-run` changes nothing).

1. **new** (list): Add <name> to install/<list>.txt in `REPO:dotfiles` (`DOC:install_install-sh`([../install/install_install-sh.md](../install/install_install-sh.md)))
2. **new** (install): Install it now: `SCRIPT:install.sh(sh)` with the matching step (apt, snaps or flatpaks)
3. **you** (other): A program from another company's repo instead goes in install/third-party.md (by hand); a program built from source gets its own install_<name> script (new script install_<name>)
4. **you** (key): Add a key for it if wanted: a `bindsym <key> exec <command>` line in `FILE:~/.config/sway/config`; check with `sway -C`; reload (`KEY:Super+Shift+c`) (`DOC:sway_keys`([../sway/sway_keys.md](../sway/sway_keys.md)))
5. **you** (cheatsheet): Add a line for it to the right cheat sheet in `FOLDER:$CHEATSHEETS` (a new sway key goes in sway.md, marked *(added)*) (`DOC:sway_keys`([../sway/sway_keys.md](../sway/sway_keys.md)))
6. **you** (commit): Commit and push each repo it changed (`REPO:scripts`, `REPO:dotfiles`)

## Where things are

| Touched | By step |
|---|---|
| `FILE:install/<list>.txt` (`REPO:dotfiles`) | list |
| `SCRIPT:install.sh(sh)` | install |
| `FILE:install/third-party.md` | other |
| `FILE:~/.config/sway/config` | key |
| `FOLDER:$CHEATSHEETS` | cheatsheet |
| `REPO:scripts` | commit |
| `REPO:dotfiles` | commit |

## When something goes wrong

- **`new` stops with a message:** it stops at the first step that fails and names it; the steps before it are done. Fix the cause, then do the remaining steps by hand from the list above.

## Why it's set up this way

- **One map for every kind of change** (2026-12-12, Q122-Q124): every place a change touches is listed once, in `FILE:docs/workflows/workflows.yaml`; `SCRIPT:new(py)`, these pages and the AI all read the same map, so nothing is forgotten.
