---
description: Every alias and shell function on `MACHINE:main`, what each one runs, and where each is defined.
order: 3
applies-to: `MACHINE:main`
---

# Every alias and function

Applies to: `MACHINE:main`.

## How it works

Aliases are in `FILE:$SHELL_CONFIG_DIR/aliases`, shell functions in `FILE:$SHELL_CONFIG_DIR/functions` (`DOC:shell_files`([shell_files.md](shell_files.md))). Both exist only in terminals: a script or a sway key can't use them. Commands that are scripts (in `FOLDER:$HOME_SCRIPTS/bin`) are listed in `FILE:$HOME_SCRIPTS/COMMANDS.md` instead (`DOC:tools_overview`([../tools/tools_overview.md](../tools/tools_overview.md))).

**Shorter commands:**

| Name | Runs | What for |
|---|---|---|
| `ALIAS:ex` | `exit` | close the terminal |
| `ALIAS:v` | `nvim` | the editor |
| `ALIAS:py` | `python3` | Python |
| `ALIAS:cm` | `chezmoi` | the dotfiles (`DOC:configs_chezmoi`([../configs/configs_chezmoi.md](../configs/configs_chezmoi.md))) |
| `ALIAS:t` | `todo-txt` | the todo list in `ENV:$TODO_FILE` |
| `ALIAS:venv` | `source venv/bin/activate` | turn on the Python virtual env in the current folder |
| `ALIAS:xclipp` | `wl-copy` | `<command> \| xclipp` copies the output to the clipboard |

**Commands with options built in:**

| Name | Runs | What for |
|---|---|---|
| `ALIAS:ls` | `ls -la --color=auto` | every `ls` lists everything, hidden files too, with details |
| `ALIAS:grep` | `grep --colour=auto` | matches in colour |
| `ALIAS:shred` | `sudo shred -u -z -n 3` | overwrite a file 3 times, then zeros, then delete the file (asks for sudo) |

**Go to a folder:**

| Name | Goes to |
|---|---|
| `ALIAS:s` | `ENV:$HOME_SCRIPTS` |
| `ALIAS:p` | `~/git_controlled/programs` |
| `ALIAS:sb` | `ENV:$SECOND_BRAIN` |
| `ALIAS:ub` | `FOLDER:/usr/local/bin` |
| `ALIAS:l` | `ENV:$JOB_LOGS` (every job's log) |
| `FUNCTION:cdf [words]` | any folder in home, picked with `APP:fzf` (`SCRIPT:ff(sh) -d` does the picking) |

**Open a file in the editor, or reload one:**

| Name | Opens |
|---|---|
| `ALIAS:rc` | `FILE:~/.bashrc` |
| `ALIAS:so` | reloads `FILE:~/.bashrc` in the current terminal |
| `ALIAS:a` | `FILE:$SHELL_CONFIG_DIR/aliases` |
| `ALIAS:ct` | `timers` (the scheduled jobs: `DOC:jobs-and-email_timers`([../jobs-and-email/jobs-and-email_timers.md](../jobs-and-email/jobs-and-email_timers.md))) |
| `ALIAS:back` | `FILE:$BACKUPS/user-maintained-clonezilla-backups-log.txt` (the `APP:clonezilla` log you keep) |
| `ALIAS:tmux_conf` | `FILE:~/.tmux.conf` |
| `ALIAS:tmux_conf_r` | reloads `FILE:~/.tmux.conf` in the running `APP:tmux` |
| `ALIAS:tmux_help` | `FILE:$SECOND_BRAIN/tmux_commands.md` |
| `ALIAS:sway_help` | `FILE:~/.cheatsheets/sway.md` |
| `ALIAS:nvimconfig` | `FILE:~/.config/nvim/init.lua` |
| `FUNCTION:n <name>` | the file with exactly that name in `FOLDER:$SECOND_BRAIN/the_ontology`, in `APP:nvim` |

**Programs:**

| Name | Runs |
|---|---|
| `FUNCTION:lft` | the log-first app (`FOLDER:$ARCH_DIR/20261129013226_the-endeavour/lft_app`), in a subshell, so the folder you're in stays the same |
| `FUNCTION:launch-claude`, `FUNCTION:launch-deepseek`, `FUNCTION:launch-gemini`, `FUNCTION:launch-agent-sandbox` | the agent sandbox (`DOC:install_agent-sandbox`([../install/install_agent-sandbox.md](../install/install_agent-sandbox.md))) |
| `FUNCTION:bt` | turns Bluetooth off if on, on if off |
| `ALIAS:bing` | plays `FILE:~/Music/Sounds/ringback1.wav` |
| `ALIAS:relog` | `swaymsg exit`: logs out of sway |

**Backups:**

| Name | Runs |
|---|---|
| `ALIAS:idrive` | `APP:idrive`'s command-line client, from `FOLDER:/opt/IDriveForLinux/bin` (`DOC:backups_idrive`([../backups/backups_idrive.md](../backups/backups_idrive.md))) |
| `ALIAS:bs` | `APP:idrive`'s backup set file in `APP:nvim`, with sudo |

**`MACHINE:backup-server` (the t430), over SSH:**

| Name | Runs |
|---|---|
| `ALIAS:1` | `ssh maintenance@10.0.0.3`: the t430's `maintenance` account (for changes to the main account) |
| `ALIAS:2` | `ssh nserv@10.0.0.3`: the t430's main account |
| `ALIAS:3` | `ssh beth@10.0.0.4`: Beth's iMac |
| `ALIAS:noise` | the night noise script `FILE:~/Desktop/bash_scripts/NightScript.sh` (on the t430 the script also runs at 03:30 from cron: `DOC:machines_backup-server`([../machines/machines_backup-server.md](../machines/machines_backup-server.md))) |
| `ALIAS:ns` | opens `FILE:~/Desktop/bash_scripts/NightScript.sh` in `APP:nvim` |
| `ALIAS:pkf` | `pkill firefox`: stops the noise (the noise plays in `APP:firefox`) |
| `ALIAS:vol <0-100>` | sets the t430's volume (`FILE:~/Desktop/bash_scripts/t430volume.sh`) |

These last four are meant for a shell on the t430 (`ALIAS:2` first): the files are in the t430's home.

## How to

**Add one:** see `DOC:shell_files`([shell_files.md](shell_files.md)); then add a row here.

**See what a name runs:** `type <name>` (an alias, a function, or a command, and its definition).
