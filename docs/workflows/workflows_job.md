---
description: A script that runs on a schedule: a systemd user timer that runs it through `SCRIPT:run-job(sh)` (logged; email if it fails).
order: 2
applies-to: `MACHINE:main`
---

# Adding a job

Applies to: `MACHINE:main`.

<!-- Made by docs_workflows from workflows.yaml: edit workflows.yaml, then run docs_workflows. -->

## How it works

A script that runs on a schedule: a systemd user timer that runs it through `SCRIPT:run-job(sh)` (logged; email if it fails).

`SCRIPT:new(py)` does the steps marked **new**, then lists the steps marked **you**. What `new job` needs:

| Input | Meaning |
|---|---|
| `name` | the script to run (made first with `new script` if it doesn't exist) |
| `when` | systemd OnCalendar=, e.g. '*-*-* 01:00:00' (daily at 01:00) or 'Mon *-*-* 09:00:00' (--when) |
| `description` | what it does, one line (shown by `timers`) |

## How to

**Run:** `new job <name> <description>` (`new job --help` lists the steps; `--dry-run` changes nothing).

1. **new** (script): Make the script with `new script <name>` if there's no command <name>
2. **new** (timer): Write `FILE:$HOME_SCRIPTS/jobs/timers/<name>.timer`: OnCalendar=<when>, Persistent=true, Unit=run-job@<name>.service, the Description= line and top comments (`DOC:jobs-and-email_timers`([../jobs-and-email/jobs-and-email_timers.md](../jobs-and-email/jobs-and-email_timers.md)))
3. **new** (install): Run `install-timers`: links the timer into ~/.config/systemd/user and turns it on
4. **you** (try): Run it once now: `systemctl --user start run-job@<name>`; read its log (`timers`, Ctrl+L)
5. **you** (docs): Add or update the docs page for the area it belongs to (same page shape), then `docs_workflows` and `docs_index` (`DOC:docs_conventions`([../docs_conventions.md](../docs_conventions.md)))
6. **you** (commit): Commit and push each repo it changed (`REPO:scripts`, `REPO:dotfiles`)

## Where things are

| Touched | By step |
|---|---|
| `REPO:scripts` | script, commit |
| `FILE:$HOME_SCRIPTS/jobs/timers/<name>.timer` | timer |
| `FOLDER:~/.config/systemd/user` | install |
| `FILE:$JOB_LOGS/<name>.log` | try |
| `FOLDER:docs` (`REPO:dotfiles`) | docs |
| `REPO:dotfiles` | commit |

## When something goes wrong

- **`new` stops with a message:** it stops at the first step that fails and names it; the steps before it are done. Fix the cause, then do the remaining steps by hand from the list above.

## Why it's set up this way

- **One map for every kind of change** (2026-12-12, Q122-Q124): every place a change touches is listed once, in `FILE:docs/workflows/workflows.yaml`; `SCRIPT:new(py)`, these pages and the AI all read the same map, so nothing is forgotten.
