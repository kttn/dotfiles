---
description: What `SCRIPT:install.sh(sh)` does, step by step, how to run single steps or a dry run, and how to change what it installs.
order: 3
applies-to: every `MACHINE:` with the `full` profile
---

# install.sh

Applies to: every `MACHINE:` with the `full` profile.

## How it works

`SCRIPT:install.sh(sh)` is at the top of `REPO:dotfiles` (`FILE:~/.local/share/chezmoi/install.sh`; `APP:chezmoi` doesn't copy it into home). Every step skips what's already there, so `SCRIPT:install.sh(sh)` can be run again at any time; a step that hits a problem says so, the other steps still run, and the end of the run names the steps to run again.

| Step | Does |
|---|---|
| `check` | not root; Ubuntu; the profile is `full` (`configs` stops here) |
| `apt` | installs the missing packages in `FILE:install/apt-base.txt`, `apt-desktop.txt`, `apt-dev.txt`, `apt-extras.txt`; a package Ubuntu no longer has is skipped and named |
| `docker` | adds Docker's own apt repository and installs Docker from it (`docker-ce`, the `docker compose` plugin, …); never adds you to the `docker` group (that would be root without a password; it warns if you're in it). The agent sandbox needs it |
| `snaps` | installs the missing snaps in `FILE:install/snaps.txt` |
| `flatpaks` | adds flathub if needed; installs the missing apps in `FILE:install/flatpaks.txt` |
| `github` | checks `APP:gh` is logged in; if not, says how to log in and stops (run `SCRIPT:install.sh(sh)` again afterwards) |
| `repos` | clones each repo in `FILE:install/repos.txt` whose folder doesn't exist yet, and makes the links in `ENV:$GIT_CONTROLLED` (`REPO:dotfiles`, Working) |
| `tools` | `APP:nvim` (`SCRIPT:install_nvim(sh)`), `APP:uv` (through `APP:pipx`), `APP:nvm` with Node 20, `APP:tpm` for `APP:tmux`; `APP:yt-dlp` (a uv tool); `APP:tree-sitter-cli` (npm); Rust (`APP:rustup`); `APP:zk` (`SCRIPT:install_zk(sh)`); `APP:foot` built from source (`SCRIPT:install_foot(sh)`); the AppImages in `FILE:install/appimages/appimages.txt` (`SCRIPT:install_appimages(sh)`) |
| `session` | writes the login entry "Sway (login shell)" (`DOC:login_session`([../login/login_session.md](../login/login_session.md))) |
| `services` | `APP:syncthing` at boot; the job timers and linger (`SCRIPT:install-timers(sh)`) |
| `secrets` | makes `FOLDER:$SECRETS_DIR`; names the secret files still to restore from `APP:keepassxc` (`DOC:secrets_where`([../secrets/secrets_where.md](../secrets/secrets_where.md))) |

**Not installed by `SCRIPT:install.sh(sh)`:** packages from other companies' repos (Docker, Chrome, VS Code, …): `FILE:install/third-party.md` says where each comes from. Packages that come with Ubuntu, and ones that look unused, are listed in the package review and left out.

## How to

**Run everything:** `~/.local/share/chezmoi/install.sh`.

**See what it would do, changing nothing:** `install.sh --dry-run`.

**Run one or a few steps:** `install.sh apt snaps`. **List the steps:** `install.sh --list`.

**Add or remove a package:** edit the right `FILE:install/<list>.txt` in `REPO:dotfiles` (one per line; `#` starts a comment), commit. `SCRIPT:install.sh(sh)` installs what's listed; it never removes a package.

## Where things are

| What | Where |
|---|---|
| `SCRIPT:install.sh(sh)` | `FILE:~/.local/share/chezmoi/install.sh` |
| The lists | `FOLDER:~/.local/share/chezmoi/install` |
| Each run's log | `FILE:$JOB_LOGS/install.log` |

## When something goes wrong

- **The run ends "steps with problems":** read that step's lines in `FILE:$JOB_LOGS/install.log`, fix, then `install.sh <step>`.
- **It stopped at `github`:** log in (`gh auth login`, then `gh auth setup-git`) and run it again.

## Why it's set up this way

- **Every step safe to re-run** (2026-12-12): a half-finished setup is finished by running `SCRIPT:install.sh(sh)` again, and running it on a set-up machine is a harmless check.
- **Lists as plain files** (2026-12-12): changing what's installed is editing a list, not the script.
