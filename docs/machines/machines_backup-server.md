---
description: `MACHINE:backup-server` (the t430) as a machine: what runs on it and why, its scheduled jobs, and how to reach it.
order: 1
applies-to: `MACHINE:backup-server`
---

# The backup server (t430)

Applies to: `MACHINE:backup-server`. Names: `DOC:docs_conventions`([../docs_conventions.md](../docs_conventions.md)).

## How it works

**A ThinkPad T430** running Ubuntu 22.04 with GNOME, on all the time at home, at `10.0.0.3`; you log in as `nserv`. Its BIOS runs in legacy mode, so `APP:fwupd` can't update its firmware. Its backups, and what it keeps of `MACHINE:main`'s: `DOC:backups_backup-server`([../backups/backups_backup-server.md](../backups/backups_backup-server.md)).

**What runs on it, and why** (checked 2026-12-18; Remote Desktop, rygel and Docker removed that day):

| What | Why |
|---|---|
| SSH server | `MACHINE:main`'s backups and the weekly report log in; keys only, no passwords (`FILE:/etc/ssh/sshd_config.d/01-keys-only.conf`) |
| Plex (`plexmediaserver`) | the media library, port 32400 |
| Samba (`smbd`, `nmbd`) | shares `FOLDER:~/sambashare`, read and write, for `nserv` only |
| `APP:syncthing` (user service) | `my_notes` (as `FOLDER:~/my_notes3`) and `keepass_syncthing` with `MACHINE:main` and the phone (its settings also hold a nameless entry with the path `~`: that's only `APP:syncthing`'s template for new folders, not a share); `FILE:~/my_notes3/.stignore` skips `new_obsidian/agent-sandbox`, as `MACHINE:main`'s does, so the agent sandbox (`FOLDER:Working`, Claude's state) is never copied to the t430 |
| `APP:idrive` (`idrivecron`) | its own online backup, 02:00 |
| Mopidy | music server (web page on port 6680, this machine only) |
| Spotify | the desktop app, open; it listens for Spotify Connect on the home network |
| PulseAudio, `fluidsynth` (user services) | sound |
| `PACKAGE:smartmontools`, `APP:ufw`, `PACKAGE:unattended-upgrades` | drive health, the firewall (`DOC:network_firewall-and-ports`([../network/network_firewall-and-ports.md](../network/network_firewall-and-ports.md))), security fixes |

**Started at the t430's GNOME login** (`FOLDER:~/.config/autostart`):

| Entry | Runs |
|---|---|
| `FILE:BluetoothSpeakerConnection.desktop` ("Bluetooth Startup") | `FILE:/home/nick/Documents/StartupScripts/BluetoothSpeakerConnection`: connects the Bluetooth speaker. The path is under `/home/nick`, not the t430's home `/home/nserv` |
| `FILE:ignore-lid-switch-tweak.desktop` | `/usr/libexec/gnome-tweak-tool-lid-inhibitor`: closing the lid doesn't suspend the t430 (`APP:gnome-tweaks`' setting) |
| `FILE:spotify.desktop` | `APP:spotify`, so Spotify Connect is there after a restart |

**The t430's secrets** are in `FOLDER:~/.config/secrets`, as on `MACHINE:main`: `FOLDER:~/.ssh` and `FOLDER:~/.gnupg` are links into `FOLDER:~/.config/secrets` (`DOC:secrets_where`([../secrets/secrets_where.md](../secrets/secrets_where.md))).

**The t430's own commands** in `FOLDER:~/.local/bin`: `SCRIPT:check_deja-dup(sh)`, `SCRIPT:run-job(sh)`, `APP:chezmoi`, links to `APP:nvim` (`FOLDER:~/.local/opt/nvim`) and to `APP:uv`, `uvx`.

**Its scheduled jobs** (`nserv`'s crontab; `ct` opens it). The crontab's top sets `XDG_RUNTIME_DIR=/run/user/1000`, so its jobs can reach the sound server (PulseAudio), logged in or not:

| When | What |
|---|---|
| 00:00 | saves the crontab itself to `FILE:~/Backup/crontab_backup.txt` |
| 00:00 | `program_lists_bck.sh`: lists of installed programs |
| 03:30 | the night noise (`$ESSW $NS`, settings in `FILE:~/Desktop/bash_scripts/night_script/.backup_env_vars`); all its output goes to `FILE:~/.logs/night_scripttttt.sh.cron.log` |
| 04:30 | `chezmoi update`: the shared configs (`DOC:configs_chezmoi`([../configs/configs_chezmoi.md](../configs/configs_chezmoi.md))) |

Also: `TIMER:check_deja-dup` (daily 12:00, user timer) emails if its backup is late; `APP:timeshift` (hourly cron); and Ubuntu's own system jobs (`DOC:jobs-and-email_system-jobs`([../jobs-and-email/jobs-and-email_system-jobs.md](../jobs-and-email/jobs-and-email_system-jobs.md))).

## How to

- **Log in from `MACHINE:main`:** `ssh nserv@10.0.0.3`.
- **See what runs:** `systemctl list-units --type=service --state=running`; the user services: the same with `--user`.

## When something goes wrong

- **After a restart:** check Plex, Samba, Mopidy and `APP:syncthing` came back (`systemctl status plexmediaserver smbd mopidy`, `systemctl --user status syncthing`).
- **The night noise didn't play:** read `FILE:~/.logs/night_scripttttt.sh.cron.log`. "Connection refused" from the player means it couldn't reach the sound server: check the crontab still has the `XDG_RUNTIME_DIR` line.
- **The weekly report says the t430 can't be reached:** it's off, asleep, or off the network; it should be on all the time.

## Why it's set up this way

- **`XDG_RUNTIME_DIR` in the crontab** (2026-12-20): after the 12-16 restart, cron's jobs couldn't find the sound server any more (by a fallback that stopped working), and the noise failed for two nights; naming the location directly doesn't depend on that fallback.
- **Remote Desktop, rygel and Docker removed** (2026-12-18, Nick: "get rid of if not in use"): none had been used; fewer programs listening. Their settings are in `FILE:~/archive/20261218_remote-desktop-and-rygel-settings.txt` on the t430.
