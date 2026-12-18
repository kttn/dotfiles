---
description: Saves every repo in `ENV:$GIT_CONTROLLED` as a snapshot on its `BRANCH:backup/nightly`: every 5 minutes if anything changed, pushed to GitHub hourly and nightly.
order: 3
applies-to: `MACHINE:main`
what: Every git repo in `ENV:$GIT_CONTROLLED`
kept-by: `SCRIPT:backup_git(py)`
where-to: GitHub, `BRANCH:backup/nightly` in each repo
when: every 5 minutes if anything changed (`TIMER:snapshot_repos`); pushed hourly at :30 (`TIMER:snapshot_repos_push`) and nightly at 02:00 (`TIMER:backup_git`)
if-fails: email; `SCRIPT:report_health(py)`
---

# backup_git: the git repos

Applies to: `MACHINE:main`.

## How it works

`TIMER:backup_git` starts `SCRIPT:backup_git(py)` every night at 02:00, through `SCRIPT:run-job(sh)`. `SCRIPT:backup_git(py)` goes through every entry in `ENV:$GIT_CONTROLLED`: each entry is a repo kept there or a link to a repo kept somewhere else (`TERM:GIT:linked-repo`). Every git repo is kept or linked there (`PRINCIPLE:every-repo-is-in-git-controlled`([docs_principles.md](../docs_principles.md#every-repo-is-in-git-controlled))), and every one gets a snapshot (`PRINCIPLE:every-repo-gets-snapshots`([docs_principles.md](../docs_principles.md#every-repo-gets-snapshots))).

**For each repo, `SCRIPT:backup_git(py)`:**
1. Makes a `TERM:BACKUP-GIT:snapshot`: a commit of all the repo's files as they are on disk, half-finished work included, added to that repo's own `BRANCH:backup/nightly`. Each repo has its own `BRANCH:backup/nightly`. If no file changed since the last snapshot, `SCRIPT:backup_git(py)` makes no new snapshot.
2. Pushes the repo's `BRANCH:backup/nightly` to GitHub.
3. If the repo's `TERM:GIT:working-branch` (e.g. `BRANCH:main`) has commits that GitHub doesn't have yet, pushes the `TERM:GIT:working-branch` too.

**Every 5 minutes as well** (since 2026-12-15): `TIMER:snapshot_repos` runs `SCRIPT:snapshot_repos(sh)`, which runs `SCRIPT:backup_git(py)` without pushing: a repo where anything changed gets a snapshot; one where nothing changed gets none. Hourly at :30, `TIMER:snapshot_repos_push` does the same and pushes (skipped quietly when GitHub can't be reached). A full pass takes about a second. Repos that `FILE:repos.conf` skips are skipped here too, and both wait out a running `SCRIPT:backup_git(py)` (they skip quietly while it holds its lock). Every snapshot is kept (no thinning). Their problems (a file over the limit, a failed push) aren't emailed, which could mean an email every 5 minutes: they go to `FILE:~/.local/state/snapshot_repos.status`, and the 02:00 run emails them once a night.

**What the snapshot leaves as it was:** `SCRIPT:backup_git(py)` builds the snapshot with a separate, temporary git index, so the repo's `TERM:GIT:working-branch`, its commits, the files on disk, and what you have staged (`git status`) are exactly as before. The `TERM:GIT:working-branch` gets new commits only when you commit yourself.

**A changed file that is too big or looks like a secret:** a changed file over the size limit (10 MB; 50 MB for `.md`, `.txt` and `.jsonl` text files), or one that looks like it holds a token or a private key, is left out of that night's `TERM:BACKUP-GIT:snapshot`: the snapshot keeps the file as it was in the last snapshot, or doesn't have the file at all if the file is new. The rest of the repo is saved. `SCRIPT:backup_git(py)` then names each left-out file, with the reason, in its log and the failure email, and exits with an error.

**When `SCRIPT:backup_git(py)` makes no snapshot of a repo that night** (and says why in its log and in the failure email; the other repos are still saved):
- the repo is in the middle of a merge, rebase, cherry-pick, revert or bisect;
- the repo isn't on a branch (a detached HEAD);
- the entry in `ENV:$GIT_CONTROLLED` is a link to a folder that doesn't exist, or the folder isn't a git repo.

**Settings: `FILE:repos.conf`** (beside `SCRIPT:backup_git(py)`) has one section per repo that differs from the default, under the repo's name in `ENV:$GIT_CONTROLLED`:
- `[default]`: what every repo not listed gets: `mode = snapshot`, `size_limit_mb = 10`, `text_size_limit_mb = 50` (for `.md`, `.txt`, `.jsonl`; text files of any size are still scanned for tokens).
- A repo's own section can set `mode = skip`, with `reason = …` saying why; a repo is never left out without a reason (`PRINCIPLE:every-repo-gets-snapshots`). It can also set its own `size_limit_mb`.

`SCRIPT:backup_git(py)` exits with an error if any repo failed, so `SCRIPT:run-job(sh)` emails you. Only one `SCRIPT:backup_git(py)` runs at a time: a second one started while the first is running stops at once and says so.

## How to

**Get a file back from last night:** in that repo,
```
git checkout backup/nightly -- path/to/file
```
That writes last night's version of the file over the one on disk; the `TERM:GIT:working-branch` doesn't change until you commit. To look without changing anything: `git show backup/nightly:path/to/file`, or open `BRANCH:backup/nightly` on GitHub. `git log backup/nightly` lists the nights.

**Back up now:** `backup_git` (every repo), `backup_git my_notes` (one repo), `backup_git --dry-run` (says what it would do, changes nothing), `backup_git --no-push` (snapshots without pushing).

**Add a repo:** keep the repo in `ENV:$GIT_CONTROLLED`, or link it there: `ln -s /path/to/repo $GIT_CONTROLLED/<name>`. The repo needs a GitHub remote: `DOC:git_repos`([../git/git_repos.md](../git/git_repos.md)).

**Leave a repo out:** add a section for it to `FILE:repos.conf`, with `mode = skip` and `reason = …`.

## Where things are

| What | Where |
|---|---|
| `SCRIPT:backup_git(py)` and `FILE:repos.conf` | `FOLDER:$HOME_SCRIPTS/backups/git` (with its README) |
| `TIMER:backup_git`, `TIMER:snapshot_repos`, `TIMER:snapshot_repos_push` | `FOLDER:$HOME_SCRIPTS/jobs/timers` |
| `SCRIPT:snapshot_repos(sh)` (one script, two names: `snapshot_repos`, `snapshot_repos_push`) | `FOLDER:$HOME_SCRIPTS/backups/snapshots` |
| The frequent runs' last result | `FILE:~/.local/state/snapshot_repos.status` |
| Each run's log | `FILE:$JOB_LOGS/backup_git.log` |

## When something goes wrong

- **Email says "LEFT OUT of the snapshot" and names a file over the size limit:** add the file to that repo's `.gitignore`, or raise `size_limit_mb` for that repo in `FILE:repos.conf`.
- **Email says "LEFT OUT of the snapshot" and names a file that looks like a secret:** move the secret out of the repo (`FOLDER:$SECRETS_DIR`) and add the file to `.gitignore`.
- **"mid-merge" (or rebase, cherry-pick…) or "detached HEAD":** in that repo, finish or abort the merge (or rebase, …), or check out a branch.
- **The push was refused:** run `git push` in that repo to see GitHub's message.

## Why it's set up this way

- **Every 5 minutes** (2026-12-15, Nick: "maybe all my git repos should get 5 minute backup"): at most 5 minutes of work can be lost, in any repo, and the AI's changes to Working are recoverable minute by minute.

- **Snapshots on their own branch, not commits on your branch** (2026-12-08): the old nightly job committed half-finished work onto the `TERM:GIT:working-branch`, and the old push job reported success even when pushes failed.
