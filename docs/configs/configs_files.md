---
description: Every config file `APP:chezmoi` keeps for `MACHINE:main`, the program that reads each one, what is set in it, and the page that explains it.
order: 2
applies-to: `MACHINE:main`
---

# Every config file kept

Applies to: `MACHINE:main`. How `APP:chezmoi` keeps the files: `DOC:configs_chezmoi`([configs_chezmoi.md](configs_chezmoi.md)). `chezmoi managed` lists them all.

## How it works

**The shell and the session:**

| File | Read by | What's set |
|---|---|---|
| `FILE:~/.profile`, `FILE:~/.bashrc` | bash at login and in each terminal | load the shell files below (`DOC:shell_files`([../shell/shell_files.md](../shell/shell_files.md))) |
| `FILE:~/.config/shell-config/env`, `aliases`, `functions` | `FILE:~/.profile`, `FILE:~/.bashrc` | env vars and PATH; aliases; functions (`DOC:shell_aliases-and-functions`([../shell/shell_aliases-and-functions.md](../shell/shell_aliases-and-functions.md))) |
| `FILE:~/.config/shell-config/host-nick-ThinkPad-T430` | the t430's shell | what differs on `MACHINE:backup-server` |
| `FILE:~/.config/sway/config`, `FILE:~/.config/sway/status.sh` | `APP:sway` | keys, workspaces, startup programs; the bar's text (`DOC:sway_overview`([../sway/sway_overview.md](../sway/sway_overview.md))) |
| `FILE:~/.config/mimeapps.list` | every program that opens a file by kind (`xdg-open`) | PDFs open with `APP:zathura`, images with `APP:eog`, and the rest (`DOC:tools_terminal-programs`([../tools/tools_terminal-programs.md](../tools/tools_terminal-programs.md))) |
| `FILE:~/.config/user-dirs.dirs` | GNOME's and GTK's file windows | the standard folders: `~/Desktop`, `~/Downloads`, `~/Documents`, `~/Music`, `~/Pictures`, `~/Videos`, `~/Templates`, `~/Public` |
| `FOLDER:~/.local/share/applications` (8 files) | `APP:fuzzel` (`KEY:Super+d`) and `xdg-open` | menu entries: `APP:foot` (three: `foot`, `footclient`, `foot-server`), `APP:freeplane`, `APP:logseq`, GNOME Settings, `APP:timeshift`, `APP:visidata` |

**Programs:**

| File | Read by | What's set |
|---|---|---|
| `FILE:~/.config/foot/foot.ini` | `APP:foot` | `term=xterm-256color`; font `monospace`, size 14 |
| `FILE:~/.config/zathura/zathurarc` | `APP:zathura` | `open-first-page false`: a PDF reopens where you left off |
| `FILE:~/.config/mako/config` | `APP:mako` (the popups) | hides `APP:deja-dup`'s own "Starting scheduled backup" popup (`DOC:backups_deja-dup`([../backups/backups_deja-dup.md](../backups/backups_deja-dup.md))); everything else default |
| `FILE:~/.config/copyq/copyq.conf` (and `copyq-commands.ini`, `copyq-filter.ini`) | `APP:copyq` (clipboard history) | picking an item pastes it and closes the window; the window closes when it loses focus; items open in `APP:nvim` |
| `FILE:~/.config/fuzzel/fuzzel.ini`, `FILE:~/.config/gammastep/config.ini`, `FILE:~/.config/swaylock/config` | `APP:fuzzel` (`KEY:Super+d`), `APP:gammastep` (warm screen), `APP:swaylock` (the lock screen) | nothing yet: each file is a comment saying where the setting names are (`man fuzzel.ini`, `man gammastep`, `man swaylock`); `APP:gammastep`'s 3000 K is given on its command line in `FILE:~/.config/sway/config` |
| `FILE:~/.config/nvim/` | `APP:nvim` | the editor's whole setup (`DOC:nvim_setup`([../nvim/nvim_setup.md](../nvim/nvim_setup.md))) |
| `FILE:~/.tmux.conf` | `APP:tmux` | `DOC:tools_tmux`([../tools/tools_tmux.md](../tools/tools_tmux.md)) |
| `FILE:~/.gitconfig`, `FILE:~/.config/git/ignore` | git | your name and email, `APP:gh` as the login helper; files git ignores everywhere (`DOC:git_ignore-lists`([../git/git_ignore-lists.md](../git/git_ignore-lists.md))) |
| `FILE:~/.config/gh/config.yml` | `APP:gh` | `APP:gh`'s settings, not its login (`DOC:git_github`([../git/git_github.md](../git/git_github.md))) |
| `FILE:~/.msmtprc` | `PACKAGE:msmtp` | how the job emails are sent; the password is read from `FILE:$SECRETS_DIR/secrets_msmtp` (`DOC:jobs-and-email_email`([../jobs-and-email/jobs-and-email_email.md](../jobs-and-email/jobs-and-email_email.md))) |
| `FILE:~/.nanorc` | `APP:nano` | `set tempfile`: saves without asking |
| `FILE:~/.taskrc` | `APP:taskwarrior` (`task`) | its data in `FOLDER:~/.task` |

**Not kept, on purpose:** `FILE:~/.config/keepassxc/keepassxc.ini` (`APP:keepassxc`'s settings). `APP:keepassxc` writes its own KeeShare key (a private key for a sharing feature you don't use) into the file, so the file stays out of `REPO:dotfiles` (since 2026-12-25). The settings in the file: backup before saving; minimised to the tray on start and close; the database locks after 262 seconds idle; the clipboard clears after 30 seconds; the password generator makes 50 characters, or a passphrase of 16 words joined by `-`. On a new machine, set these in `APP:keepassxc`'s Settings window.

**Not config, also kept:** `FOLDER:~/.cheatsheets` (the cheat sheets, `KEY:Super+/`), `FILE:~/remember.md` (small things to remember, `KEY:Super+Ctrl+r`). These docs are in `REPO:dotfiles` too, but `FILE:.chezmoiignore` keeps them out of home.

## How to

**Change a setting:** edit the file in home, then `chezmoi re-add <file>` (for a copy; a link needs nothing) and commit `REPO:dotfiles`; add or change its row here.

**Keep a new config file:** `chezmoi add <file>`, commit `REPO:dotfiles`, add a row here.
