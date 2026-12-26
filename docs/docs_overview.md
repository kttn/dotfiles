---
description: The index of the docs.
applies-to: every `MACHINE:`
---

# Docs: how the setup works

How the setup is, why, and how to do things with it, so it can be understood and rebuilt later. The docs live in `REPO:dotfiles`, `FOLDER:docs` (`APP:chezmoi` doesn't copy them into home); `KEY:Super+c` lists them.

**Start with `DOC:docs_conventions`([docs_conventions.md](docs_conventions.md)):** how every name is written (`APP:deja-dup`, `SCRIPT:backup_git(py)`, …), the machines, the env vars, and the shape of every page.

## The whole setup at a glance

How the parts fit together; each box is explained in the area named beside it. Solid arrows run every night or on a timer; dashed arrows are by hand or rare.

```mermaid
flowchart LR
  subgraph MAIN["MACHINE:main (t490)"]
    direction TB
    HOME["home (~)"]
    REPOS["ENV:$GIT_CONTROLLED: the repos<br/>scripts, dotfiles, my_notes, programs, freemind, Working"]
    BK["FOLDER:$BACKUPS<br/>firefox, spotify, package-lists, etc"]
    SYS["the system (/)"]
    TS["FOLDER:/timeshift"]
    TIMERS["systemd timers → SCRIPT:run-job(sh)<br/>(jobs-and-email)"]
    CZ["APP:chezmoi<br/>config files as links (configs)"]
    INST["SCRIPT:install.sh(sh)<br/>(install)"]
    NEW["SCRIPT:new(py) + workflows.yaml<br/>(workflows)"]
  end

  BSRV["MACHINE:backup-server (t430)"]
  GH["GitHub"]
  SSD["two external SSDs"]
  USB["USB stick"]
  PHONE["phone"]
  MAIL["email to you<br/>(only on failure;<br/>weekly health report)"]

  TIMERS -->|"00:00–01:00 SCRIPT:backup_firefox / spotify / package-lists"| BK
  TIMERS -->|"02:00 SCRIPT:backup_git(py): BRANCH:backup/nightly"| GH
  TIMERS -->|"03:30 APP:deja-dup, all of home, sftp"| BSRV
  TIMERS -->|"a job fails / Sunday report"| MAIL
  REPOS ---|"push / pull (git)"| GH
  HOME --- REPOS
  HOME --- BK
  SYS -->|"APP:timeshift: boot, daily, weekly, monthly"| TS
  MAIN -.->|"APP:clonezilla, Mon + Thu overnight"| SSD
  HOME -.->|"SCRIPT:backup_notes-usb(sh), by hand"| USB
  HOME <-->|"APP:syncthing: notes, KeePass file"| PHONE
  HOME <-->|"APP:syncthing"| BSRV
  GH -.->|"new machine: clone"| INST
  GH -.->|"new machine: chezmoi init"| CZ
  NEW -.->|"adds scripts, jobs, configs, secrets"| REPOS
```

The table is built by `SCRIPT:docs_index(py)`.

<!-- pages:start -->
| Doc | About |
|---|---|
| `DOC:docs_conventions`([docs_conventions.md](docs_conventions.md)) | How the docs are written: the kinds of names, suffixes, machines, env vars, terms, and the shape of every page. |
| `DOC:docs_principles`([docs_principles.md](docs_principles.md)) | The rules the setup follows, each with a name that other docs cite. |
| `DOC:ai_overview`([ai/ai_overview.md](ai/ai_overview.md)) | How an AI works on `MACHINE:main` and `MACHINE:backup-server` without being able to touch them: every change goes through `SCRIPT:ai_run(sh)`, which shows it, checks it, asks you, records it and runs it. (2 pages) |
| `DOC:backups_overview`([backups/backups_overview.md](backups/backups_overview.md)) | What's backed up, where to, how often, how you hear of a failure, how to get things back. (12 pages) |
| `DOC:configs_overview`([configs/configs_overview.md](configs/configs_overview.md)) | How the config files on `MACHINE:main` are kept: `APP:chezmoi`, with every config in `REPO:dotfiles`. (2 pages) |
| `DOC:git_overview`([git/git_overview.md](git/git_overview.md)) | How git and GitHub are set up on `MACHINE:main`: where the repos are, how git logs in to GitHub, what git ignores, and how repos are backed up. (3 pages) |
| `DOC:install_overview`([install/install_overview.md](install/install_overview.md)) | Setting up a machine from a blank Ubuntu: the two profiles, the steps from first boot, what `SCRIPT:install.sh(sh)` does, and restoring `MACHINE:main` after a disk dies. (5 pages) |
| `DOC:jobs-and-email_overview`([jobs-and-email/jobs-and-email_overview.md](jobs-and-email/jobs-and-email_overview.md)) | How scheduled jobs run on `MACHINE:main`, how each run is logged, and how failures and the weekly report reach you by email. (5 pages) |
| `DOC:login_overview`([login/login_overview.md](login/login_overview.md)) | What happens from the login screen to a working desktop on `MACHINE:main`: the session, the env vars, and every program started at login. (3 pages) |
| `DOC:machines_overview`([machines/machines_overview.md](machines/machines_overview.md)) | The two machines: what each is for, and where each one's page is. (1 page) |
| `DOC:network_overview`([network/network_overview.md](network/network_overview.md)) | The home network and what each machine lets in: the firewalls, SSH between the machines, and what listens where. (1 page) |
| `DOC:nvim_overview`([nvim/nvim_overview.md](nvim/nvim_overview.md)) | The editor on `MACHINE:main`, `APP:nvim`: how `APP:nvim` is installed and set up, the plugins and keys, and how `APP:nvim` saves. (2 pages) |
| `DOC:secrets_overview`([secrets/secrets_overview.md](secrets/secrets_overview.md)) | Every secret on `MACHINE:main` in one place: where each secret lives, what uses each, how secrets are kept out of git, screens and backups, what the protections do and don't cover, and what to do when one leaks. (4 pages) |
| `DOC:shell_overview`([shell/shell_overview.md](shell/shell_overview.md)) | The shell on `MACHINE:main` (bash): where env vars, aliases and functions live, PATH, history, and the terminal tools. (3 pages) |
| `DOC:sway_overview`([sway/sway_overview.md](sway/sway_overview.md)) | The desktop (sway) on `MACHINE:main`, and what's different from GNOME. (7 pages) |
| `DOC:tools_overview`([tools/tools_overview.md](tools/tools_overview.md)) | The terminal and the tools used every day on `MACHINE:main`: `APP:foot`, `APP:tmux`, the small terminal programs, and `APP:logseq`. (3 pages) |
| `DOC:updates_overview`([updates/updates_overview.md](updates/updates_overview.md)) | How `MACHINE:main` stays up to date: the kinds of update, which update themselves, and how to do the rest. (3 pages) |
| `DOC:workflows_overview`([workflows/workflows_overview.md](workflows/workflows_overview.md)) | Adding anything to the setup (a script, a job, a config, a secret, a startup program, a desk, a program) or retiring something: one map of every step, and the command `SCRIPT:new(py)` that follows it. (8 pages) |
<!-- pages:end -->

Adding anything (a script, a job, a secret, ...): `DOC:workflows_overview`([workflows/workflows_overview.md](workflows/workflows_overview.md)).
