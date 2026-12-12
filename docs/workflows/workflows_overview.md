---
description: Adding anything to the setup (a script, a job, a config, a secret, a startup program, a desk, a program) or retiring something: one map of every step, and the command `SCRIPT:new(py)` that follows it.
applies-to: `MACHINE:main`
---

# Workflows: adding or retiring anything

Applies to: `MACHINE:main`. Names: `DOC:docs_conventions`([../docs_conventions.md](../docs_conventions.md)).

## How it works

`FILE:docs/workflows/workflows.yaml` in `REPO:dotfiles` lists every kind of change, what each needs, and every step, with what each step touches. `SCRIPT:new(py)` does the steps a command can do safely and lists the rest; `SCRIPT:docs_workflows(py)` writes one page per kind from the map (the pages below).

## How to

- **See the kinds:** `new`. **See one kind's steps:** `new <kind> --help`.
- **Add something:** `new <kind> <name> ...` (`--dry-run` first to see what it will do).
- **Change a workflow:** edit `FILE:docs/workflows/workflows.yaml`, then `docs_workflows && docs_index`, commit `REPO:dotfiles`. `docs_workflows --check` says whether the pages match the map.

## Where things are

| What | Where |
|---|---|
| The map | `FILE:docs/workflows/workflows.yaml` in `REPO:dotfiles` |
| `SCRIPT:new(py)` | `FOLDER:$HOME_SCRIPTS/scripts-tools/new` |
| `SCRIPT:docs_workflows(py)` | `FOLDER:$HOME_SCRIPTS/docs/workflows` |

## Why it's set up this way

- **Machine-readable** (Nick, 2026-12-06: "a CLEAR map of everything that gets updated when anything is added (and the docs)", "somewhat machine readable"): one file the command, the docs and the AI all follow.

<!-- pages:start -->
| Page | About |
|---|---|
| `DOC:workflows_script`([workflows_script.md](workflows_script.md)) | A new command: a bash or Python script in `REPO:scripts`, on PATH through scripts/bin. |
| `DOC:workflows_job`([workflows_job.md](workflows_job.md)) | A script that runs on a schedule: a systemd user timer that runs it through `SCRIPT:run-job(sh)` (logged; email if it fails). |
| `DOC:workflows_config`([workflows_config.md](workflows_config.md)) | A config file chezmoi keeps in `REPO:dotfiles` (as a link, or a copy for private or executable files). |
| `DOC:workflows_secret`([workflows_secret.md](workflows_secret.md)) | A password or token a program needs: a file in `FOLDER:$SECRETS_DIR`, readable only by you, with its value kept in `APP:keepassxc`. |
| `DOC:workflows_startup`([workflows_startup.md](workflows_startup.md)) | A program that starts once when you log in to sway (`exec login-only`). |
| `DOC:workflows_desk`([workflows_desk.md](workflows_desk.md)) | A sway desk: a workspace that opens a set of programs for one kind of work, started by desk_<name>. |
| `DOC:workflows_program`([workflows_program.md](workflows_program.md)) | An installed program, kept in install.sh's lists so a new machine gets it too. |
| `DOC:workflows_retire`([workflows_retire.md](workflows_retire.md)) | Taking something out of use: archived first, every reference found, then removed. |
<!-- pages:end -->
