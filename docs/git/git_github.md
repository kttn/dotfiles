---
description: How git logs in to GitHub on `MACHINE:main` (through `APP:gh`, with a fine-grained token kept by `APP:gh`), and what that token can and can't do.
order: 2
applies-to: `MACHINE:main`
---

# GitHub login

Applies to: `MACHINE:main`.

## How it works

Git logs in to GitHub through `APP:gh`, GitHub's command-line tool:
- `APP:gh` was logged in once with `gh auth login`, using a **fine-grained personal access token** with no expiry date; `APP:gh` keeps the token itself, in `FOLDER:$SECRETS_DIR/gh`.
- `gh auth setup-git` made `APP:gh` git's credential helper for github.com (in `FILE:~/.gitconfig`), so `git push` and `git pull` ask `APP:gh` for the login.
- No token is in any remote URL, env var, script or config file in a repo.

**What the token can do:** read and write the contents of every repo in your account, new repos included.

**What the token can't do:** create a repo (that needs the "Administration" permission, which the token doesn't have). New GitHub repos are made on GitHub's site.

## How to

**Make a new GitHub repo:** github.com → New repository → name, Private, no README; then in the local repo: `git remote add origin https://github.com/kttn/<name>.git`, `git push -u origin main`.

**Check the login:** `gh auth status`.

**Log in again** (new machine, or a new token): make a fine-grained token on GitHub (Settings → Developer settings → Personal access tokens → Fine-grained; all repositories; Contents: read and write), keep it in `APP:keepassxc`, then `gh auth login` (paste the token when asked) and `gh auth setup-git`.

## Where things are

| What | Where |
|---|---|
| `APP:gh`'s login | kept by `APP:gh` in `FOLDER:$SECRETS_DIR/gh` (`ENV:$GH_CONFIG_DIR` points `APP:gh` there; `FOLDER:~/.config/gh` is a link to the same folder, for programs started without the env var); never in a repo |
| git's credential helper line | `FILE:~/.gitconfig` |
| A copy of the token | `APP:keepassxc` |

## When something goes wrong

- **`git push` asks for a username and password:** `APP:gh` isn't git's credential helper; run `gh auth setup-git`.
- **"Resource not accessible by personal access token":** the token lacks that permission (e.g. creating a repo); do that on GitHub's site.
- **"Bad credentials":** the token was revoked; make a new one (above).

## Why it's set up this way

- **No token in URLs or files** (2026-11-29): a token in a remote URL or a script ends up in logs, git history and backups; tokens found that way were revoked.
