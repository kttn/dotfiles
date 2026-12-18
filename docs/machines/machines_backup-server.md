---
description: `MACHINE:backup-server` (the t430) as a machine: what runs on it and why, its scheduled jobs, and how to reach it.
order: 1
applies-to: `MACHINE:backup-server`
---

# The backup server (t430)

Applies to: `MACHINE:backup-server`. Names: `DOC:docs_conventions`([../docs_conventions.md](../docs_conventions.md)).

## How it works

**A ThinkPad T430** running Ubuntu 22.04 with GNOME, on all the time at home, at `10.0.0.3`; you log in as `nserv`. Its BIOS runs in legacy mode, so `APP:fwupd` can't update its firmware. Its backups, and what it keeps of `MACHINE:main`'s: `DOC:backups_backup-server`([../backups/backups_backup-server.md](../backups/backups_backup-server.md)).

**What runs on it, and why** (checked 2026-12-18):

| What | Why |
|---|---|
| SSH server | `MACHINE:main`'s backups and the weekly report log in; keys only, no passwords (`FILE:/etc/ssh/sshd_config.d/01-keys-only.conf`) |
| Plex (`plexmediaserver`) | the media library, port 32400 |
| Samba (`smbd`, `nmbd`) | shares `FOLDER:~/sambashare`, read and write, for `nserv` only |
| `APP:syncthing` (user service) | `my_notes` (as `FOLDER:~/my_notes3`) and `keepass_syncthing` with `MACHINE:main` and the phone; also a third entry with no name and the path `~` (the whole home folder?): to check (TODO) |
| `APP:idrive` (`idrivecron`) | its own online backup, 02:00 |
| Mopidy | music server (web page on port 6680, this machine only) |
| Spotify | the desktop app, open; it listens for Spotify Connect on the home network |
| PulseAudio, `fluidsynth` (user services) | sound |
| rygel (user service) | shares media to devices on the home network (UPnP); to decide whether it's wanted (TODO) |
| GNOME Remote Desktop (user service) | running; stopped on `MACHINE:main` on 12-15; to decide here (TODO) |
| Docker | installed and running; nothing of these docs uses it (TODO: what for) |
| `PACKAGE:smartmontools`, `APP:ufw`, `PACKAGE:unattended-upgrades` | drive health, the firewall (`DOC:network_firewall-and-ports`([../network/network_firewall-and-ports.md](../network/network_firewall-and-ports.md))), security fixes |

**Its scheduled jobs** (`nserv`'s crontab; `ct` opens it):

| When | What |
|---|---|
| 00:00 | saves the crontab itself to `FILE:~/Backup/crontab_backup.txt` |
| 00:00 | `program_lists_bck.sh`: lists of installed programs |
| 03:30 | the night noise (`$ESSW $NS`, settings in `FILE:~/Desktop/bash_scripts/night_script/.backup_env_vars`) |
| 04:30 | `chezmoi update`: the shared configs (`DOC:configs_chezmoi`([../configs/configs_chezmoi.md](../configs/configs_chezmoi.md))) |

Also: `TIMER:check_deja-dup` (daily 12:00, user timer) emails if its backup is late; `APP:timeshift` (hourly cron); and Ubuntu's own system jobs (`DOC:jobs-and-email_system-jobs`([../jobs-and-email/jobs-and-email_system-jobs.md](../jobs-and-email/jobs-and-email_system-jobs.md))).

## How to

- **Log in from `MACHINE:main`:** `ssh nserv@10.0.0.3`.
- **See what runs:** `systemctl list-units --type=service --state=running`; the user services: the same with `--user`.

## When something goes wrong

- **After a restart:** check Plex, Samba, Mopidy and `APP:syncthing` came back (`systemctl status plexmediaserver smbd mopidy`, `systemctl --user status syncthing`).
- **The weekly report says the t430 can't be reached:** it's off, asleep, or off the network; it should be on all the time.
