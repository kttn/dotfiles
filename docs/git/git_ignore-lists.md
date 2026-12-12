---
description: The files git never tracks on `MACHINE:main`: one ignore list for every repo, plus each repo's own `.gitignore`.
order: 3
applies-to: `MACHINE:main`
---

# Ignore lists

Applies to: `MACHINE:main`.

## How it works

Two kinds of ignore list:
- **The machine-wide list**, `FILE:~/.config/git/ignore` (kept by `APP:chezmoi`): files no repo on `MACHINE:main` should track, e.g. editor swap files, `.env` files, caches, virtual environments. Git reads `FILE:~/.config/git/ignore` for every repo, with no setting needed.
- **Each repo's own `.gitignore`**: what that one repo leaves out, e.g. `REPO:my_notes` leaves out media folders, audio, video and PDF files, and the agent sandbox.

**Example env files are tracked:** `.env` and `.env.*` are ignored everywhere, except `.env.example`, which holds no secrets and shows what a program needs (`!.env.example` in `FILE:~/.config/git/ignore`).

## How to

**Ignore a file in one repo:** add the file's name or a pattern to that repo's `.gitignore`, commit.

**Ignore a file in every repo:** add the file's name or a pattern to `FILE:~/.config/git/ignore`, then commit `REPO:dotfiles` (`chezmoi git -- commit -am "..."`, `chezmoi git -- push`).

**Track a file an ignore list leaves out:** add `!<pattern>` after the pattern that ignores the file (in the same list), or `git add -f <file>` for one file.

**See which list ignores a file:** `git check-ignore -v <file>`.

## Where things are

| What | Where |
|---|---|
| The machine-wide list | `FILE:~/.config/git/ignore` (in `REPO:dotfiles`) |
| A repo's own list | `.gitignore` at the repo's top |

## When something goes wrong

- **A file you expected in git isn't there:** `git check-ignore -v <file>` names the list and the line that ignores the file.

## Why it's set up this way

- **One machine-wide list** (2026-12-05): the same junk (swap files, caches, `.env`) was being left out, or not, repo by repo.
