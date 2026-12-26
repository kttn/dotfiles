---
description: Setting up a new machine from a blank Ubuntu 24.04, in order: the first commands, GitHub, chezmoi, install.sh, then the secrets, sync and the session.
order: 1
applies-to: every `MACHINE:`
---

# A new machine, step by step

Applies to: every `MACHINE:`.

## How to

1. **Install Ubuntu 24.04** (Desktop), with your user name `nick`. Connect to the network.
2. **The first tools:** `sudo apt update && sudo apt install -y git gh curl keepassxc syncthing`.
3. **Syncthing:** `systemctl --user enable --now syncthing`, open `http://127.0.0.1:8384`, add `MACHINE:backup-server` and the phone as devices, and accept the shared folders (KeePass, notes, tasks).
4. **The password manager:** open `FILE:$KEEPASS_FILE` (`~/keepass_syncthing/passwords.kdbx`, from `APP:syncthing`, or from the USB stick) in `APP:keepassxc`. Everything after this step takes its passwords and tokens from here.
5. **The secrets folder and the keys** (`PRINCIPLE:every-secret-in-secrets-dir`([../docs_principles.md](../docs_principles.md#every-secret-in-secrets-dir))): the env vars don't exist yet, so the paths are written out:
   - make the folder and the links: `mkdir -m 700 ~/.config/secrets ~/.config/secrets/ssh ~/.config/secrets/gnupg ~/.config/secrets/gh`, then `ln -s ~/.config/secrets/ssh ~/.ssh`, `ln -s ~/.config/secrets/gnupg ~/.gnupg`, `ln -s ~/.config/secrets/gh ~/.config/gh` (so ssh, gpg and `APP:gh` write into `FOLDER:$SECRETS_DIR` from the start);
   - the SSH key: from the KeePassXC entry "Keys: SSH and GPG", save the attachment `id_rsa` as `FILE:~/.ssh/id_rsa` (`chmod 600`; `ssh-keygen -y -f ~/.ssh/id_rsa > ~/.ssh/id_rsa.pub` remakes the public half);
   - the GPG key: from the KeePassXC entry for the GPG key, save the attachment (the exported private key) where only you can read it, `gpg --import <file>` (asks for the key's passphrase, in the same entry), then `shred -u <file>`.
6. **Log in to GitHub:** take the token from `APP:keepassxc` (or make a new fine-grained one on GitHub), then `gh auth login` (GitHub.com, HTTPS, paste the token) and `gh auth setup-git` (`DOC:git_github`([../git/git_github.md](../git/git_github.md))).
7. **Install `APP:chezmoi`:** `sh -c "$(curl -fsLS get.chezmoi.io)" -- -b ~/.local/bin` (later, `SCRIPT:install_chezmoi(sh)` keeps it up to date).
8. **Fetch the configs:** `~/.local/bin/chezmoi init --apply https://github.com/kttn/dotfiles.git`. `APP:chezmoi` asks which profile (`DOC:install_profiles`([install_profiles.md](install_profiles.md))); pick `full` for your own machine.
9. **Open a new terminal** (so the new `FILE:~/.bashrc` and env vars are read), then run `~/.local/share/chezmoi/install.sh`. It asks for your sudo password; it takes a while (`DOC:install_install-sh`([install_install-sh.md](install_install-sh.md))).
10. **The secrets:** restore each secret file `SCRIPT:install.sh(sh)` named, from `APP:keepassxc` (`DOC:secrets_where`([../secrets/secrets_where.md](../secrets/secrets_where.md))).
11. **The session:** log out; on the login screen pick "Sway (login shell)" from the gear, log in.
12. **The rest by hand:** the agent sandbox (`DOC:install_agent-sandbox`([install_agent-sandbox.md](install_agent-sandbox.md))), `APP:firefox` (sign in to Firefox Sync), the third-party packages wanted (`FILE:install/third-party.md`), `APP:deja-dup` (point it at `MACHINE:backup-server`; its schedule stays off: `DOC:backups_deja-dup`([../backups/backups_deja-dup.md](../backups/backups_deja-dup.md))).
13. **Check:** `report_health` lists anything still missing.

## Why it's set up this way

- **The secrets folder before the first login** (2026-12-21): `APP:gh`, ssh and gpg then write into `FOLDER:$SECRETS_DIR` from the start, and nothing has to be moved later.
- **The password manager first** (2026-12-13): the GitHub token and the keys come from `APP:keepassxc`, so `APP:syncthing` and `APP:keepassxc` go before the GitHub login.
- **GitHub before chezmoi:** `REPO:dotfiles` is private, so `APP:chezmoi` can fetch it only once git can log in.
