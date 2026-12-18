---
description: Both machines' firewalls (`APP:ufw`): what each lets in and why; SSH between the machines; and what listens on each machine.
order: 1
applies-to: `MACHINE:main`, `MACHINE:backup-server`
---

# Firewalls, SSH and open ports

Applies to: `MACHINE:main`, `MACHINE:backup-server`. Names: `DOC:docs_conventions`([../docs_conventions.md](../docs_conventions.md)).

## How it works

**Both machines run `APP:ufw`, on at every boot:** everything coming in is refused unless a rule allows it; everything going out is allowed.

| Rule | `MACHINE:main` | `MACHINE:backup-server` |
|---|---|---|
| Anything from the home network (`10.0.0.0/24`) | allowed | allowed |
| Anything from local IPv6 (`fe80::/10`) | allowed | allowed |
| KDE Connect (ports 1714–1764, tcp and udp), from anywhere | allowed | — |
| Anything else coming in | refused | refused |

**SSH:** `MACHINE:main` logs in to `MACHINE:backup-server` (`nserv@10.0.0.3`) with its SSH key, `FILE:~/.ssh/id_rsa`. The nightly `APP:deja-dup` backup and the weekly health report use that key unattended. `MACHINE:main` runs no SSH server.

**What listens, and why** (checked 2026-12-18; a port is reachable from outside the machine only if the firewall allows it):

| `MACHINE:main` | Port | Why |
|---|---|---|
| `APP:kdeconnect` | 1716; 1739 and nearby during a transfer | the phone |
| `APP:syncthing` | 22000 (sync), 21027 (finding devices); 8384 (its web page, this machine only) | notes and the KeePass file to the phone and the t430 |
| Samba | 139, 445 | sharing folders on the home network (which folders: to document, TODO) |
| `APP:idrive` | one port, changes (this machine only) | its client |
| CUPS | 631 (this machine only) | printing |
| unknown | 31752 | to be identified (TODO) |

| `MACHINE:backup-server` | Port | Why |
|---|---|---|
| SSH | 22 | `MACHINE:main`'s backups and checks |
| Plex | 32400 | the media library |
| Samba | 139, 445 | sharing folders |
| `APP:syncthing` | 22000, 21027; 8384 (this machine only) | as on `MACHINE:main` |
| Spotify | 57621 and others | Spotify Connect on the home network |
| rygel | (several) | sharing media to devices on the home network (UPnP); to decide whether it's wanted (TODO) |

## How to

- **See the rules:** `sudo ufw status verbose`.
- **Allow something new:** `sudo ufw allow from 10.0.0.0/24 to any port <port> comment '<why>'` (home network only, with a comment saying why); add the port to the table above.
- **See what listens now:** `sudo ss -tulpn` (with the program names).

## When something goes wrong

- **A device on the home network can't reach a service:** check the service listens (`sudo ss -tulpn`); the firewall already allows the whole home network.
- **The phone can't find the laptop in KDE Connect:** ports 1714–1764 must stay allowed from anywhere.

## Why it's set up this way

- **Fewer services listening** (2026-12-15): iperf3's server, OpenVPN and GNOME Remote Desktop are stopped and disabled on `MACHINE:main`; Samba is kept.
- **Refuse by default, allow the home network** (2026-12-15): on any other network the laptop joins, nothing on it is reachable except KDE Connect.
