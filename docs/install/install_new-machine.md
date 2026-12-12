---
description: Setting up a new machine from a blank Ubuntu 24.04, in order: the first commands, GitHub, chezmoi, install.sh, then the secrets, sync and the session.
order: 1
applies-to: every `MACHINE:`
---

# A new machine, step by step

Applies to: every `MACHINE:`.

## How to

1. **Install Ubuntu 24.04** (Desktop), with your user name `nick`. Connect to the network.
2. **The first tools:** `sudo apt update && sudo apt install -y git gh curl`.
3. **Log in to GitHub:** make a fine-grained token on GitHub (or take the current one from `APP:keepassxc`), then `gh auth login` (GitHub.com, HTTPS, paste the token) and `gh auth setup-git` (`DOC:git_github`([../git/git_github.md](../git/git_github.md))).
4. **Install `APP:chezmoi`:** `sh -c "$(curl -fsLS get.chezmoi.io)" -- -b ~/.local/bin` (later, `SCRIPT:install_chezmoi(sh)` keeps it up to date).
5. **Fetch the configs:** `~/.local/bin/chezmoi init --apply https://github.com/kttn/dotfiles.git`. `APP:chezmoi` asks which profile (`DOC:install_profiles`([install_profiles.md](install_profiles.md))); pick `full` for your own machine.
6. **Open a new terminal** (so the new `FILE:~/.bashrc` and env vars are read), then run `~/.local/share/chezmoi/install.sh`. It asks for your sudo password; it takes a while (`DOC:install_install-sh`([install_install-sh.md](install_install-sh.md))).
7. **The password manager:** get `FILE:$KEEPASS_FILE` (from `APP:syncthing` once paired, step 8, or from the USB stick), open it in `APP:keepassxc`.
8. **Syncthing:** open `http://127.0.0.1:8384`, add `MACHINE:backup-server` and the phone as devices, and accept the shared folders (KeePass, notes, tasks).
9. **The secrets:** restore each secret file `SCRIPT:install.sh(sh)` named, from `APP:keepassxc` (`DOC:secrets_where`([../secrets/secrets_where.md](../secrets/secrets_where.md))).
10. **The session:** log out; on the login screen pick "Sway (login shell)" from the gear, log in.
11. **The rest by hand:** `APP:firefox` (sign in to Firefox Sync), the third-party packages wanted (`FILE:install/third-party.md`), `APP:deja-dup` (point it at `MACHINE:backup-server`; its schedule stays off: `DOC:backups_deja-dup`([../backups/backups_deja-dup.md](../backups/backups_deja-dup.md))).
12. **Check:** `report_health` lists anything still missing.

## Why it's set up this way

- **GitHub before chezmoi:** `REPO:dotfiles` is private, so `APP:chezmoi` can fetch it only once git can log in.
