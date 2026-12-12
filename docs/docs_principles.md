---
description: The rules the setup follows, each with a name that other docs cite.
applies-to: every `MACHINE:`
---

# Principles

Each principle has a name (`PRINCIPLE:name`, see `DOC:docs_conventions`) and the other docs cite the principle by that name. Moving here from the records' `FILE:principles.md` one by one, as the docs cite them.

## every-repo-gets-snapshots

Every repo in `ENV:$GIT_CONTROLLED`, kept there or linked there (`TERM:GIT:linked-repo`), gets a nightly `TERM:BACKUP-GIT:snapshot` from `SCRIPT:backup_git(py)`. A repo is left out only with a reason written in `FILE:repos.conf`, never silently.

## every-repo-is-in-git-controlled

Every git repo is either kept in `ENV:$GIT_CONTROLLED` or has a link to the repo there. `ENV:$GIT_CONTROLLED` is the list of everything git keeps; a repo not in it isn't backed up by `SCRIPT:backup_git(py)`.

## email-only-on-failure

A job emails only when the job fails; everything else is in the weekly `SCRIPT:report_health(py)` email. No desktop pop-ups.

## jobs-run-from-timers

Every scheduled job runs from a `TIMER:`, through `SCRIPT:run-job(sh)`, which logs each run. A run missed while the computer was off runs when the computer is back on.

## underscore-narrows-hyphen-is-a-space

In file, folder and command names, `_` narrows: the category first, then the item (`backup_firefox` is the Firefox one of the backups; `backups_deja-dup.md` is the Déjà Dup page of the backups docs). `-` stands for a space within a name (`deja-dup`, `apps-that-need-root`). No spaces or capitals. Env var names are the exception: capitals, digits and `_` only (`ENV:$BACKUPS`).
