---
description: Setting up a machine from a blank Ubuntu: the two profiles, the steps from first boot, what `SCRIPT:install.sh(sh)` does, and restoring `MACHINE:main` after a disk dies.
applies-to: every `MACHINE:`
---

# Install: a new machine

Applies to: every `MACHINE:`. Names: `DOC:docs_conventions`([../docs_conventions.md](../docs_conventions.md)).

1. Install Ubuntu 24.04, log in to GitHub, install `APP:chezmoi`, and fetch `REPO:dotfiles` (`DOC:install_new-machine`([install_new-machine.md](install_new-machine.md))).
2. `APP:chezmoi` asks once which profile the machine gets (`DOC:install_profiles`([install_profiles.md](install_profiles.md))).
3. For the `full` profile, `SCRIPT:install.sh(sh)` installs the rest (`DOC:install_install-sh`([install_install-sh.md](install_install-sh.md))).
4. To put `MACHINE:main` back after a disk dies, add your data from the backups (`DOC:install_restore-main`([install_restore-main.md](install_restore-main.md))).

<!-- pages:start -->
| Page | About |
|---|---|
| `DOC:install_new-machine`([install_new-machine.md](install_new-machine.md)) | Setting up a new machine from a blank Ubuntu 24.04, in order: the first commands, GitHub, chezmoi, install.sh, then the secrets, sync and the session. |
| `DOC:install_profiles`([install_profiles.md](install_profiles.md)) | The three kinds of machine setup: `full` (dotfiles plus everything `SCRIPT:install.sh(sh)` installs), `server` (dotfiles plus the terminal toolkit) and `configs` (dotfiles only), chosen once at `chezmoi init`. |
| `DOC:install_install-sh`([install_install-sh.md](install_install-sh.md)) | What `SCRIPT:install.sh(sh)` does, step by step, how to run single steps or a dry run, and how to change what it installs. |
| `DOC:install_restore-main`([install_restore-main.md](install_restore-main.md)) | Putting `MACHINE:main` back after its disk dies or is replaced: the fast way (a Clonezilla image) and the clean way (a new install plus your data from the backups). |
| `DOC:install_agent-sandbox`([install_agent-sandbox.md](install_agent-sandbox.md)) | Getting the agent sandbox (the AI container) working on a new machine, from backup: Docker, the sandbox folder, its keys, and claude-state. |
<!-- pages:end -->
