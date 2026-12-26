---
description: Where every git repo on `MACHINE:main` is: kept in `ENV:$GIT_CONTROLLED` or linked there, with each repo's GitHub remote.
order: 1
applies-to: `MACHINE:main`
---

# The repos

Applies to: `MACHINE:main`.

## How it works

`ENV:$GIT_CONTROLLED` is the list of every git repo on `MACHINE:main` (`PRINCIPLE:every-repo-is-in-git-controlled`([../docs_principles.md](../docs_principles.md#every-repo-is-in-git-controlled))). Each entry in `ENV:$GIT_CONTROLLED` is either:
- a repo kept there, e.g. `REPO:scripts`; or
- a link to a repo kept somewhere else (`TERM:GIT:linked-repo`), e.g. `REPO:dotfiles`, linked from `APP:chezmoi`'s own folder.

A repo is kept wherever suits the repo; a repo kept outside `ENV:$GIT_CONTROLLED` gets a link in `ENV:$GIT_CONTROLLED`. `SCRIPT:backup_git(py)` snapshots every entry each night (`DOC:backups_git`([../backups/backups_git.md](../backups/backups_git.md))).

**The repos:**

| Entry in `ENV:$GIT_CONTROLLED` | Kept | GitHub remote | What it holds |
|---|---|---|---|
| `REPO:agent-sandbox-working` | link to Working | `kttn/agent-sandbox` | Working: the projects done with the AI |
| `REPO:dotfiles` | link to `FOLDER:~/.local/share/chezmoi` | `kttn/dotfiles` | the config files, kept by `APP:chezmoi`, and these docs |
| `REPO:freemind` | here | `kttn/freemind` | `APP:freemind` maps |
| `REPO:lft-app` | link to `FOLDER:$ARCH_DIR/20261129013226_the-endeavour/lft_app/tool` | `kttn/lft-app` | the log-first app's code (`FUNCTION:lft` runs the app) |
| `REPO:lft-app-content` | link to `FOLDER:$ARCH_DIR/20261129013226_the-endeavour/lft_app` | `kttn/lft-app-content` | the log-first app's content (log, doing, thinking-knowledge, records, reference, archive); `FOLDER:tool` inside is a separate repo, `REPO:lft-app` |
| `REPO:my_notes` | here | `kttn/my-notes` | the notes (`ENV:$SECOND_BRAIN`) |
| `REPO:programs` | here | `kttn/programs` | programs with their own dependencies, moving out of `REPO:scripts`: `FOLDER:tts` (`SCRIPT:tts`: reads a file aloud with Kokoro) and `FOLDER:chess` (`SCRIPT:chess_blindfold-drill`); `ALIAS:p` goes there |
| `REPO:scripts` | here | `kttn/homescripts` | the scripts (`ENV:$HOME_SCRIPTS`) |

All are private on GitHub; `kttn` is your main GitHub account. Each repo's `TERM:GIT:working-branch` is `BRANCH:main`.

## How to

**Add a repo:**
1. Make the repo (`git init`) where it belongs.
2. Make the GitHub repo on GitHub's site (`APP:gh` can't create repos: `DOC:git_github`([git_github.md](git_github.md))), then `git remote add origin https://github.com/kttn/<name>.git` and `git push -u origin main`.
3. If the repo isn't in `ENV:$GIT_CONTROLLED`, link the repo there: `ln -s /path/to/repo $GIT_CONTROLLED/<name>`.
4. From the next night, `SCRIPT:backup_git(py)` snapshots the repo.

**See the state of every repo** (uncommitted work, unpushed commits): `report_health`, section "repos" (`DOC:jobs-and-email_health-report`([../jobs-and-email/jobs-and-email_health-report.md](../jobs-and-email/jobs-and-email_health-report.md))).

## Where things are

| What | Where |
|---|---|
| The list of repos | `ENV:$GIT_CONTROLLED` (`~/git_controlled`) |
| Each repo's GitHub page | `https://github.com/kttn/<remote name>` |

## When something goes wrong

- **A link in `ENV:$GIT_CONTROLLED` points nowhere** (the repo was moved): `SCRIPT:backup_git(py)` reports "broken link"; point the link at the repo's new place: `ln -sfn /new/path $GIT_CONTROLLED/<name>`.

## Why it's set up this way

- **One folder lists every repo** (2026-12-03): one place to see what git keeps, and one place `SCRIPT:backup_git(py)` and `SCRIPT:report_health(py)` read; repos still live where they suit.
