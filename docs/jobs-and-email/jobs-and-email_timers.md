---
description: The systemd user timers that start every scheduled job, the schedule, and how to add, run, pause or remove a job.
order: 1
applies-to: `MACHINE:main`
---

# Timers: the job schedule

Applies to: `MACHINE:main`.

## How it works

Every scheduled job is started by a systemd user timer, `TIMER:<name>`, defined in a file `<name>.timer` in `FOLDER:$HOME_SCRIPTS/jobs/timers`. Each `<name>.timer` file says:
- `OnCalendar=`: when the job runs;
- `Persistent=true`: if `MACHINE:main` was off or asleep at that time, the job runs as soon as `MACHINE:main` is back;
- `Unit=run-job@<name>.service`: what the timer starts.

`SERVICE:run-job@.service` is one template for every job: `SERVICE:run-job@<name>` loads `FILE:~/.config/shell-config/env` (so the job has the full PATH and env vars), waits up to 2 minutes for the network, then runs `SCRIPT:run-job(sh) <name>` (`DOC:jobs-and-email_run-job`([jobs-and-email_run-job.md](jobs-and-email_run-job.md))).

**The schedule:**

| Timer | When | Runs |
|---|---|---|
| `TIMER:backup_spotify` | 00:00 | `SCRIPT:backup_spotify(py)` |
| `TIMER:backup_firefox` | 00:30 | `SCRIPT:backup_firefox(py)` |
| `TIMER:backup_package-lists` | 01:00 | `SCRIPT:backup_package-lists(sh)` |
| `TIMER:backup_git` | 02:00 | `SCRIPT:backup_git(py)` |
| `TIMER:backup_deja-dup` | 03:30 | `SCRIPT:backup_deja-dup(sh)` |
| `TIMER:update_flatpaks` | 12:30 | `SCRIPT:update_flatpaks(sh)` |
| `TIMER:report_health` | Sundays 10:00 | `SCRIPT:report_health(py) --email`, through its own `SERVICE:report_health` (the template can't pass an argument) |
| `TIMER:check_secret-places` | Mondays 10:30 | `SCRIPT:check_secret-places(sh)`: secrets outside `ENV:$SECRETS_DIR`, both machines (`DOC:secrets_where`([../secrets/secrets_where.md](../secrets/secrets_where.md))) |
| `TIMER:scan_secrets` | Mondays 11:00 | `SCRIPT:scan_secrets(sh)`: secrets in the git repos (`DOC:secrets_handling`([../secrets/secrets_handling.md](../secrets/secrets_handling.md))) |
| `TIMER:snapshot_repos` | every 5 minutes | `SCRIPT:snapshot_repos(sh)`: a snapshot of each repo that changed, not pushed (`DOC:backups_git`([../backups/backups_git.md](../backups/backups_git.md))) |
| `TIMER:snapshot_repos_push` | hourly at :30 | `SCRIPT:snapshot_repos(sh)` as `snapshot_repos_push`: the same, then pushed |

**Linger** is on (`loginctl enable-linger`), so the timers run at boot and while you're logged out, not only while you're logged in.

`SCRIPT:install-timers(sh)` links every file in `FOLDER:$HOME_SCRIPTS/jobs/timers` into `FOLDER:~/.config/systemd/user`, enables every timer, turns on linger, and turns off timers whose files are gone. Because the files are links, editing a file in `FOLDER:$HOME_SCRIPTS/jobs/timers` edits the live timer.

## How to

**See every job, its next and last run, and its last result:** `KEY:Super+t` (or `timers`, `ALIAS:ct`). In that list: Enter opens the job's `.timer` and `.service` files, Ctrl+L its log, Ctrl+R runs it now, Ctrl+J its journal.

**Run a job now:** `KEY:Super+t`, pick the job, Ctrl+R; or `systemctl --user start run-job@<name>`; or run the script by name (then nothing is logged by `SCRIPT:run-job(sh)`).

**Add a job:** `new job <name> "<what it does>" --when "<OnCalendar>"` makes the script (if there's none), writes `FILE:$HOME_SCRIPTS/jobs/timers/<name>.timer` and runs `install-timers`, then lists the rest (`DOC:workflows_job`([../workflows/workflows_job.md](../workflows/workflows_job.md))).

**Pause a job:** `systemctl --user stop <name>.timer` (until the next login) or `systemctl --user disable --now <name>.timer` (until `install-timers` runs again).

**Remove a job:** delete its `<name>.timer` from `FOLDER:$HOME_SCRIPTS/jobs/timers`, run `install-timers`, commit.

**After editing a timer file:** `systemctl --user daemon-reload` (or `install-timers`).

## Where things are

| What | Where |
|---|---|
| The timer files, `SERVICE:run-job@.service`, `SCRIPT:install-timers(sh)` | `FOLDER:$HOME_SCRIPTS/jobs/timers` (with its README) |
| The live links to them | `FOLDER:~/.config/systemd/user` |
| `SCRIPT:timers(sh)` (`KEY:Super+t`) | `FOLDER:$HOME_SCRIPTS/jobs/timers` |
| Each job's runs, in the journal | `journalctl --user -u run-job@<name>` |

## When something goes wrong

- **A job didn't run at all:** `systemctl --user list-timers` shows each timer's last and next run; if a timer is missing, run `install-timers`.
- **A job runs but can't find a command or env var:** `SERVICE:run-job@.service` reads only `FILE:~/.config/shell-config/env`, not `FILE:~/.bashrc`; aliases and functions aren't available to jobs.

## Why it's set up this way

- **Timers, not cron** (2026-12-05): cron skips a run when the machine is off at that time; a timer with `Persistent=true` runs it as soon as the machine is back, and every run is in the journal.
- **The timer files in `REPO:scripts`** (2026-12-05): the schedule is versioned with the scripts, and a new machine gets it with `install-timers`.
