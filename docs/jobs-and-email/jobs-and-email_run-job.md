---
description: The wrapper that runs every scheduled job, logs each run, and emails you only when a job fails.
order: 2
applies-to: `MACHINE:main`
---

# run-job: logging and failure emails

Applies to: `MACHINE:main`.

## How it works

`SCRIPT:run-job(sh) <command> [arguments]` runs one job and:
1. finds `<command>` on PATH (or takes a path); if `<command>` isn't found or isn't executable, logs "NOT STARTED", emails you, and exits 127;
2. takes a lock for that job, so a second copy of the same job started while the first runs does nothing (and says so in the log);
3. runs `<command>`, capturing everything it prints;
4. appends to `FILE:~/.local/state/logs/<name>.log` a START line, the output, and an END line with the exit code and how long the job took;
5. writes `FILE:~/.local/state/logs/<name>.last`: one line with the run's time, exit code and duration (`SCRIPT:report_health(py)` and `KEY:Super+t` read it);
6. if the exit code isn't 0, emails `ENV:$REPORT_EMAIL` (`DOC:jobs-and-email_email`([jobs-and-email_email.md](jobs-and-email_email.md))): subject `[job FAILED] <name> on <machine> (exit <code>)`, with the command, the time, the exit code, the log's path and the last 200 lines of output;
7. exits with the job's own exit code.

`<name>` is the command's file name, e.g. `backup_git`. Every job's script must exit with an error when it fails; that's the only way `SCRIPT:run-job(sh)` knows (`PRINCIPLE:email-only-on-failure`([../docs_principles.md](../docs_principles.md#email-only-on-failure))).

## How to

**Read a job's log:** `KEY:Super+t`, pick the job, Ctrl+L; or open `FILE:~/.local/state/logs/<name>.log`.

**Run a job through `SCRIPT:run-job(sh)` by hand** (logged and emailed like a scheduled run): `run-job <name>`.

## Where things are

| What | Where |
|---|---|
| `SCRIPT:run-job(sh)` | `FOLDER:$HOME_SCRIPTS/jobs/run-job` |
| Logs, last results, locks | `FOLDER:~/.local/state/logs` (`<name>.log`, `<name>.last`, `.<name>.lock`) |

## When something goes wrong

- **The log has "failed, and no email sent":** `ENV:$REPORT_EMAIL` wasn't set or the `mail` command is missing; check `FILE:~/.config/shell-config/env` and `DOC:jobs-and-email_email`([jobs-and-email_email.md](jobs-and-email_email.md)).
- **The log has "already running, skipped":** a previous run of that job was still going.

## Why it's set up this way

- **One wrapper for every job** (2026-12-05): replaced two older wrappers (one for shell scripts, one for Python) that emailed on every run, and reported success even when a step failed.
