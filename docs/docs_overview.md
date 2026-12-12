---
description: The index of the docs.
applies-to: every `MACHINE:`
---

# Docs: how the setup works

How the setup is, why, and how to do things with it, so it can be understood and rebuilt later. The docs live in `REPO:dotfiles`, `FOLDER:docs` (`APP:chezmoi` doesn't copy them into home); `KEY:Super+c` lists them.

**Start with `DOC:docs_conventions`([docs_conventions.md](docs_conventions.md)):** how every name is written (`APP:deja-dup`, `SCRIPT:backup_git(py)`, …), the machines, the env vars, and the shape of every page.

The table is built by `SCRIPT:docs_index(py)`.

<!-- pages:start -->
| Doc | About |
|---|---|
| `DOC:docs_conventions`([docs_conventions.md](docs_conventions.md)) | How the docs are written: the kinds of names, suffixes, machines, env vars, terms, and the shape of every page. |
| `DOC:docs_principles`([docs_principles.md](docs_principles.md)) | The rules the setup follows, each with a name that other docs cite. |
| `DOC:backups_overview`([backups/backups_overview.md](backups/backups_overview.md)) | What's backed up, where to, how often, how you hear of a failure, how to get things back. (11 pages) |
| `DOC:configs_overview`([configs/configs_overview.md](configs/configs_overview.md)) | How the config files on `MACHINE:main` are kept: `APP:chezmoi`, with every config in `REPO:dotfiles`. (1 page) |
| `DOC:git_overview`([git/git_overview.md](git/git_overview.md)) | How git and GitHub are set up on `MACHINE:main`: where the repos are, how git logs in to GitHub, what git ignores, and how repos are backed up. (3 pages) |
| `DOC:install_overview`([install/install_overview.md](install/install_overview.md)) | Setting up a machine from a blank Ubuntu: the two profiles, the steps from first boot, what `SCRIPT:install.sh(sh)` does, and restoring `MACHINE:main` after a disk dies. (4 pages) |
| `DOC:jobs-and-email_overview`([jobs-and-email/jobs-and-email_overview.md](jobs-and-email/jobs-and-email_overview.md)) | How scheduled jobs run on `MACHINE:main`, how each run is logged, and how failures and the weekly report reach you by email. (4 pages) |
| `DOC:login_overview`([login/login_overview.md](login/login_overview.md)) | What happens from the login screen to a working desktop on `MACHINE:main`: the session, the env vars, and every program started at login. (2 pages) |
| `DOC:nvim_overview`([nvim/nvim_overview.md](nvim/nvim_overview.md)) | The editor on `MACHINE:main`, `APP:nvim`: how `APP:nvim` is installed and set up, the plugins and keys, and how `APP:nvim` saves. (2 pages) |
| `DOC:secrets_overview`([secrets/secrets_overview.md](secrets/secrets_overview.md)) | Every secret on `MACHINE:main` in one place: where each secret lives, what uses each, how secrets are kept out of git, screens and backups, what the protections do and don't cover, and what to do when one leaks. (4 pages) |
| `DOC:shell_overview`([shell/shell_overview.md](shell/shell_overview.md)) | The shell on `MACHINE:main` (bash): where env vars, aliases and functions live, PATH, history, and the terminal tools. (2 pages) |
| `DOC:sway_overview`([sway/sway_overview.md](sway/sway_overview.md)) | The desktop (sway) on `MACHINE:main`, and what's different from GNOME. (7 pages) |
| `DOC:tools_overview`([tools/tools_overview.md](tools/tools_overview.md)) | The terminal and the tools used in the terminal on `MACHINE:main`: `APP:foot`, `APP:tmux`, and the small programs used every day. (2 pages) |
| `DOC:updates_overview`([updates/updates_overview.md](updates/updates_overview.md)) | How `MACHINE:main` stays up to date: the kinds of update, which update themselves, and how to do the rest. (3 pages) |
| `DOC:workflows_overview`([workflows/workflows_overview.md](workflows/workflows_overview.md)) | Adding anything to the setup (a script, a job, a config, a secret, a startup program, a desk, a program) or retiring something: one map of every step, and the command `SCRIPT:new(py)` that follows it. (8 pages) |
<!-- pages:end -->

Adding anything (a script, a job, a secret, ...): `DOC:workflows_overview`([workflows/workflows_overview.md](workflows/workflows_overview.md)).
