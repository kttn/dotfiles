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
| `DRIVE:` | a hard drive or SSD, by its role; narrowed by `INTERNAL:` or `EXTERNAL:`, and an internal one by its machine (below) | `DRIVE:EXTERNAL:main-backup-drive` |
| `TERM:` | a word with a set meaning in these docs (below) | `TERM:GIT:working-branch` |
| `PRINCIPLE:` | a rule the setup follows; defined in `DOC:docs_principles` | `PRINCIPLE:every-repo-gets-snapshots` |
| `DOC:` | one of these docs | `DOC:backups_deja-dup` |
| `AI:` | an AI, by its role (`DOC:ai_overview`([ai/ai_overview.md](ai/ai_overview.md))) | `AI:orchestrator` |
| `CONTAINER:` | a container, by its role | `CONTAINER:orchestrator` |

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

## Drives

Hard drives and SSDs, named by their role like machines, so a replaced drive only changes this table (Nick, 2026-12-14). `INTERNAL:` or `EXTERNAL:` says whether it's inside a machine; an internal drive also names its machine (`MACHINE:main`, `MACHINE:backup-server`). Other storage (USB sticks, the t430's DVD drive) isn't named here.

| Drive | What it is | Holds | Usually on |
|---|---|---|---|
| `DRIVE:INTERNAL:MACHINE:main:system-drive` | TEAM 512 GB NVMe SSD | `MACHINE:main`'s system and home, and its `APP:timeshift` snapshots | inside the t490 |
| `DRIVE:INTERNAL:MACHINE:backup-server:system-drive` | Kingston 240 GB SATA SSD | `MACHINE:backup-server`'s system and home | inside the t430 |
| `DRIVE:EXTERNAL:main-backup-drive` | WD Red Plus 4 TB hard drive (WD40EFPX), USB | every Déjà Dup backup, the t430's `APP:timeshift` snapshots (`DOC:backups_backup-server`([backups/backups_backup-server.md](backups/backups_backup-server.md))) | `MACHINE:backup-server`, at `FOLDER:/media/nserv` |
| `DRIVE:EXTERNAL:clonezilla-bootable-drive-1` | SanDisk Extreme 1 TB SSD ("sandisk-extreme-1tb-external-drive") | `APP:clonezilla` images of `MACHINE:main` (`DOC:backups_clonezilla`([backups/backups_clonezilla.md](backups/backups_clonezilla.md))) | plugged into `MACHINE:main` for an image |
| `DRIVE:EXTERNAL:clonezilla-bootable-drive-2` | silver 1 TB ("silver-1tb-external-drive") | `APP:clonezilla` images of `MACHINE:main` | as drive 1 |

**When a drive is replaced:** change its row here. For `DRIVE:EXTERNAL:main-backup-drive`, also point `APP:timeshift` on the t430 at the new drive (it remembers the drive by its ID) and copy the backup folders across.

## Env vars for locations

A location that has an env var is written as the env var: `ENV:$BACKUPS/firefox`, not `~/backups/firefox`. The values:

| Env var | On `MACHINE:main` |
|---|---|
| `ENV:$GIT_CONTROLLED` | `~/git_controlled` |
| `ENV:$HOME_SCRIPTS` | `ENV:$GIT_CONTROLLED/scripts` (`REPO:scripts`) |
| `ENV:$SECOND_BRAIN` | `ENV:$GIT_CONTROLLED/my_notes` (`REPO:my_notes`) |
| `ENV:$LOGSEQ_GRAPH_LOCATION` | `ENV:$SECOND_BRAIN/logseq` (the `APP:logseq` graph) |
| `ENV:$ARCHITECTURE_DOCKER_CONTAINER_DIR` | `ENV:$SECOND_BRAIN/new_obsidian/agent-sandbox/` (the agent sandbox folder) |
| `ENV:$ARCH_DIR` | `ENV:$ARCHITECTURE_DOCKER_CONTAINER_DIR/Working/` (`FOLDER:Working` on `MACHINE:main`) |
| `ENV:$AI_OUT` | `ENV:$ARCH_DIR/LinuxSetupRejig/host/out.txt` (output handed to the AI) |
| `ENV:$SHELL_CONFIG_DIR` | `~/.config/shell-config` (the shell's env, aliases, functions) |
| `ENV:$SHELL_ENV` | `ENV:$SHELL_CONFIG_DIR/env` (the env file itself) |
| `ENV:$FUNCTIONS` | `ENV:$SHELL_CONFIG_DIR/functions` |
| `ENV:$FREEMIND` | `~/snap/freemind/4` (`APP:freemind`'s files) |
| `ENV:$TASKS_ORG` | `~/ical_task_files` |
| `ENV:$TODO_DIR` | `~/todotxt` (`APP:todo-txt`) |
| `ENV:$TODO_FILE`, `ENV:$DONE_FILE`, `ENV:$REPORT_FILE` | `ENV:$TODO_DIR/todo.txt`, `done.txt`, `report.txt` |
| `ENV:$BACKUPS` | `~/backups` |
| `ENV:$ETC_BACKUPS` | `ENV:$BACKUPS/etc` (`SCRIPT:backup_etc(sh)`'s copies) |
| `ENV:$KEEPASS_FILE` | the `APP:keepassxc` password file |
| `ENV:$JOB_LOGS` | `~/.local/state/logs` (every job's log and last result) |
| `ENV:$ARCHIVE` | `~/archive` (retired things) |
| `ENV:$SECRETS_DIR` | `~/.config/secrets` (secret files; never in git) |
| `ENV:$GH_CONFIG_DIR` | `ENV:$SECRETS_DIR/gh` (`APP:gh`'s login) |
| `ENV:$GNUPGHOME` | `ENV:$SECRETS_DIR/gnupg` (the GPG keys) |
| `ENV:$APPIMAGES` | `~/.local/opt/appimages` |
| `ENV:$CHEATSHEETS` | `~/.cheatsheets` |
| `ENV:$T430_BACKUP_DRIVE` | `/media/nserv` on `MACHINE:backup-server` (`DRIVE:EXTERNAL:main-backup-drive`) |
| `ENV:$T430_DEJA_DUP_BACKUPS` | `ENV:$T430_BACKUP_DRIVE/n-t430/deja-dup-home` (the t430's own home backups) |
| `ENV:$T490_DEJA_DUP_BACKUPS` | `ENV:$T430_BACKUP_DRIVE/n-t490/deja-dup-home-new-3` (`MACHINE:main`'s home backups, kept on the t430) |

All are set in `FILE:~/.config/shell-config/env` (agreed 2026-12-12: one env var per shared location). A location written out in full has no env var. The env vars that aren't locations (`ENV:$EDITOR`, `ENV:$VISUAL`, `ENV:$JAVA_HOME`, `ENV:$REPORT_EMAIL`) are in `DOC:shell_files`([shell/shell_files.md](shell/shell_files.md)).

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
