---
description: How `APP:chezmoi` keeps the config files on `MACHINE:main`: links into `REPO:dotfiles`, which files are copies instead, and how to add, edit and commit.
order: 1
applies-to: `MACHINE:main` and `MACHINE:backup-server`
---

# chezmoi

Applies to: `MACHINE:main` and `MACHINE:backup-server`.

## How it works

`APP:chezmoi` keeps the config files in one git repo, `APP:chezmoi`'s **source**: `FOLDER:~/.local/share/chezmoi`, which is `REPO:dotfiles` (linked into `ENV:$GIT_CONTROLLED`, so `SCRIPT:backup_git(py)` snapshots it nightly; GitHub `kttn/dotfiles`, private).

**Links, not copies (symlink mode):** `FILE:~/.config/chezmoi/chezmoi.toml` sets `mode = "symlink"`. So a config file in home, e.g. `FILE:~/.config/sway/config`, is a link to its file in the source: editing the file in home edits the source, and only a commit is needed.

**Files that stay copies:** `APP:chezmoi` can't link these kinds, so the file in home is a copy:
- executable files (source name starts `executable_`), e.g. `FILE:~/.config/sway/status.sh`;
- private files, mode 600 (source name starts `private_`), e.g. `FILE:~/.msmtprc`;
- templates and encrypted files (none now).

After editing a copy in home, `chezmoi re-add <file>` copies the change into the source.

**What's kept:** the shell files, sway, `APP:tmux`, `APP:nvim`, `APP:foot`, git's settings and ignore list, the cheat sheets, `FILE:~/.msmtprc`, starter configs for `APP:zathura`, `APP:mako`, `APP:gammastep`, `APP:swaylock`, `APP:fuzzel`, and the menu entries we changed. `chezmoi managed` lists every file.

**These docs** are in the source too, `FOLDER:docs`; `FILE:.chezmoiignore` keeps `FOLDER:docs` out of home.

**No automatic commits:** `APP:chezmoi` commits nothing by itself; you commit. Anything uncommitted is still saved nightly in `REPO:dotfiles`' `BRANCH:backup/nightly` (`DOC:backups_git`([../backups/backups_git.md](../backups/backups_git.md))), and `SCRIPT:report_health(py)` lists uncommitted changes.

**On `MACHINE:backup-server` (the t430)** (since 2026-12-15, Q139-Q140):
- **What it gets:** the shell files, git, nano, `APP:tmux` and `APP:nvim`; `FILE:.chezmoiignore` skips the desktop configs (sway, foot, KeePassXC, CopyQ, …) when the hostname is `nick-ThinkPad-T430`. Profile `configs` (dotfiles only), symlink mode, like here.
- **Its own settings:** `FILE:~/.config/shell-config/host-nick-ThinkPad-T430` (the night noise, `vol`, `deja`, `ct` for its crontab, IDrive), loaded last by `FILE:~/.bashrc`, so it wins over the shared aliases where they differ. `FILE:~/.bashrc` loads `host-<hostname>` on any machine that has one.
- **How it reads the private repo:** a **read-only deploy key** (`FILE:~/.ssh/dotfiles_deploy` on the t430, through the `github-dotfiles` entry in its `FILE:~/.ssh/config`), added on GitHub under `REPO:dotfiles`' Settings → Deploy keys. It can fetch, never push.
- **Getting changes:** nightly at 04:30 its crontab runs `chezmoi update --force`, writing `FILE:~/.local/state/chezmoi-update.status`; `SCRIPT:report_health(py)` flags a failed or missing run. **Edit on `MACHINE:main` only**: an edit made on the t430 can't be pushed and is overwritten at the next update.
- **Before chezmoi:** its old `.bashrc`, `.profile` and `~/aliases+envvars` are in `FILE:~/archive/20261215002706_shell-files-before-chezmoi.tar.gz` on the t430.

## How to

**Edit a config:** open the file in home (or `KEY:Super+c`, type its name), save, then commit:
```
chezmoi git -- add -A
chezmoi git -- commit -m "what changed"
chezmoi git -- push
```
(`ALIAS:cm` is `chezmoi`.)

**Edit a copy** (executable or private): edit in home, then `chezmoi re-add <file>`, then commit.

**Add a new config:** `chezmoi add <file>` (the file in home becomes a link into the source), then commit.

**Stop keeping a file:** first check whether the file in home is a link into `REPO:dotfiles` (`ls -l <file>`). If it is, replace the link with a real copy first (`cp --remove-destination "$(readlink -f <file>)" <file>`): `chezmoi forget` deletes the file in `REPO:dotfiles`, so a link would be left pointing at nothing, and the settings would be gone (2026-12-25: `APP:keepassxc`'s settings, put back from git). Then `chezmoi forget <file>`, and commit.

**See what differs between home and the source:** `chezmoi status`, `chezmoi diff`; `chezmoi verify` says nothing if all match.

**On a new machine:** `DOC:install_new-machine`([../install/install_new-machine.md](../install/install_new-machine.md)).

## Where things are

| What | Where |
|---|---|
| The source (`REPO:dotfiles`) | `FOLDER:~/.local/share/chezmoi` (also `ENV:$GIT_CONTROLLED/dotfiles`) |
| `APP:chezmoi`'s settings | `FILE:~/.config/chezmoi/chezmoi.toml` |
| `APP:chezmoi` itself | `FOLDER:~/.local/opt/chezmoi-<version>`, linked as `FILE:~/.local/bin/chezmoi` (installed by `SCRIPT:install_chezmoi(sh)`) |

## When something goes wrong

- **`sed -i` on a config turned the link into a plain file:** use `sed --follow-symlinks -i`; to fix, `chezmoi apply <file>` (after copying any change into the source).
- **`chezmoi status` lists a file:** `chezmoi diff <file>` shows how home and the source differ; `chezmoi re-add <file>` keeps home's version, `chezmoi apply <file>` keeps the source's.

## Why it's set up this way

- **Symlink mode** (2026-12-05): editing a config edits the repo; nothing to copy back by hand, except the few copies.
- **Commits by hand, snapshots nightly** (2026-12-11): your history says what you meant to change; the nightly snapshot means nothing is lost meanwhile (`PRINCIPLE:every-repo-gets-snapshots`([../docs_principles.md](../docs_principles.md#every-repo-gets-snapshots))).
