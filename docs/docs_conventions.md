---
description: How the docs are written: the kinds of names, suffixes, machines, env vars, terms, and the shape of every page.
applies-to: every `MACHINE:`
---

# Conventions

How every doc is written, so that each name says what it is and nothing has to be guessed. Read this first.

## Names: colonation

Every named thing is written as its kind, a colon, then its name, in code style: `APP:deja-dup`.

- The kind is in capitals. A kind can be narrowed by another kind: `TERM:GIT:working-branch` is a term (`TERM:`) that belongs to git (`GIT:`).
- The name is lower case and hyphenated: `APP:deja-dup`, `APP:timeshift`.
- A name that is a real file, folder, command or variable keeps its exact spelling: `SCRIPT:backup_git(py)`, `FILE:~/.msmtprc`, `ENV:$BACKUPS`.
- A thing is named again every time it's meant: never "it", "this" or "they".

### The kinds

| Kind | What it names | Example |
|---|---|---|
| `APP:` | a program you use (with a window or a command) | `APP:deja-dup` |
| `PACKAGE:` | something installed (apt, snap, flatpak) that you don't use directly | `PACKAGE:udiskie` |
| `SCRIPT:` | one of our scripts, in `REPO:scripts`; its language in brackets after the name | `SCRIPT:backup_git(py)` |
| `FUNCTION:` | a shell function (`FILE:~/.config/shell-config/functions`) | `FUNCTION:relog` |
| `ALIAS:` | a shell alias | `ALIAS:back` |
| `KEY:` | a key or key combination | `KEY:Super+c` |
| `TIMER:` | a systemd user timer: runs a job at set times | `TIMER:backup_git` |
| `SERVICE:` | a systemd service | `SERVICE:run-job@backup_git` |
| `ENV:` | an environment variable | `ENV:$BACKUPS` |
| `FILE:` | a file | `FILE:~/.msmtprc` |
| `FOLDER:` | a folder | `FOLDER:$ARCHIVE` |
| `REPO:` | a git repo | `REPO:my_notes` |
| `BRANCH:` | a git branch | `BRANCH:backup/nightly` |
| `MACHINE:` | a computer, by its role (below) | `MACHINE:main` |
| `TERM:` | a word with a set meaning in these docs (below) | `TERM:GIT:working-branch` |
| `PRINCIPLE:` | a rule the setup follows; defined in `DOC:docs_principles` | `PRINCIPLE:every-repo-gets-snapshots` |
| `DOC:` | one of these docs | `DOC:backups_deja-dup` |

### Placeholders

A part to fill in is written lower case in angle brackets: `<area>_overview.md` means `backups_overview.md`, `sway_overview.md`, …; `~/.local/state/logs/<name>.log` means the log of the job you're looking at. Capitals are never placeholders: capitals are kinds (`APP:`) or env vars (`ENV:$BACKUPS`). Dates are written as their format: `YYYY-MM-DD`.

### Suffixes

| Suffix | Means | Example |
|---|---|---|
| `(py)` | a Python script | `SCRIPT:backup_git(py)` |
| `(sh)` | a bash script | `SCRIPT:backup_deja-dup(sh)` |

## Citing a principle, a doc or a page

The name, then straight after it, with no space, the link in brackets:

`PRINCIPLE:every-repo-gets-snapshots`([docs_principles.md](docs_principles.md#every-repo-gets-snapshots))

`DOC:backups_deja-dup`([backups/backups_deja-dup.md](backups/backups_deja-dup.md))

Links are plain Markdown, so the docs read the same on GitHub, in `APP:nvim` and in `APP:obsidian`.

## Machines

Machines are named by their role, so a new computer only changes the table below.

| Machine | Role | Now |
|---|---|---|
| `MACHINE:main` | the computer used every day | the t490 |
| `MACHINE:backup-server` | holds the backups and the media | the t430 (`nserv@10.0.0.3` on the home network) |

Every page says which machines it applies to ("Applies to: `MACHINE:main`"). Where the setup differs between machines, the page lists each machine's version under its name.

## Env vars for locations

A location that has an env var is written as the env var: `ENV:$BACKUPS/firefox`, not `~/backups/firefox`. The values:

| Env var | On `MACHINE:main` |
|---|---|
| `ENV:$GIT_CONTROLLED` | `~/git_controlled` |
| `ENV:$HOME_SCRIPTS` | `ENV:$GIT_CONTROLLED/scripts` (`REPO:scripts`) |
| `ENV:$SECOND_BRAIN` | `ENV:$GIT_CONTROLLED/my_notes` (`REPO:my_notes`) |
| `ENV:$BACKUPS` | `~/backups` |
| `ENV:$KEEPASS_FILE` | the `APP:keepassxc` password file |
| `ENV:$JOB_LOGS` | `~/.local/state/logs` (every job's log and last result) |
| `ENV:$ARCHIVE` | `~/archive` (retired things) |
| `ENV:$SECRETS_DIR` | `~/.config/secrets` (secret files; never in git) |
| `ENV:$APPIMAGES` | `~/.local/opt/appimages` |
| `ENV:$CHEATSHEETS` | `~/.cheatsheets` |

All are set in `FILE:~/.config/shell-config/env` (agreed 2026-12-12: one env var per shared location). A location written out in full has no env var.

## Terms

| Term | Means |
|---|---|
| `TERM:GIT:working-branch` | the branch of a repo that you commit to yourself, e.g. `BRANCH:main` |
| `TERM:GIT:linked-repo` | a repo kept somewhere else, with a link to it in `ENV:$GIT_CONTROLLED` |
| `TERM:BACKUP-GIT:snapshot` | a commit, made by `SCRIPT:backup_git(py)`, of all the files in a repo as they are, on `BRANCH:backup/nightly`; `TERM:GIT:working-branch` is left as it was |

## The shape of every page

1. A short header (`description:`, `applies-to:`, and for a backup the at-a-glance fields), read by `SCRIPT:docs_index(py)` to build each area's overview table.
2. **How it works.**
3. **How to.**
4. **Where things are.**
5. **When something goes wrong.**
6. **Why it's set up this way.**

**File names** follow `PRINCIPLE:underscore-narrows-hyphen-is-a-space`([docs_principles.md](docs_principles.md#underscore-narrows-hyphen-is-a-space)): a page is `<area>_<name>.md`, e.g. `backups_deja-dup.md` (`DOC:backups_deja-dup`).

Each area (`FOLDER:backups`, `FOLDER:sway`, …) has an overview page, `<area>_overview.md` (e.g. `backups_overview.md`), with a table of its pages that `SCRIPT:docs_index(py)` rebuilds. A fact is written on one page only; other pages link to that page, and may sum the fact up in a line.

The docs say how things are and how to do them, in the present tense. What was done and when is in the records, not here; "Why" may give the decision and its date.
