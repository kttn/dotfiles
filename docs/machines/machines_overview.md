---
description: The two machines: what each is for, and where each one's page is.
applies-to: `MACHINE:main`, `MACHINE:backup-server`
---

# The machines

Applies to: `MACHINE:main`, `MACHINE:backup-server`. Names: `DOC:docs_conventions`([../docs_conventions.md](../docs_conventions.md)).

| Machine | What it is | What it's for |
|---|---|---|
| `MACHINE:main` | ThinkPad T490, Ubuntu 24.04, sway, `10.0.0.2` | everyday work; every other area of these docs is about it unless a page says otherwise |
| `MACHINE:backup-server` | ThinkPad T430, Ubuntu 22.04, GNOME, `10.0.0.3`, user `nserv` | keeps `MACHINE:main`'s backups, and serves media and shared folders at home |

<!-- pages:start -->
| Page | About |
|---|---|
| `DOC:machines_backup-server`([machines_backup-server.md](machines_backup-server.md)) | `MACHINE:backup-server` (the t430) as a machine: what runs on it and why, its scheduled jobs, and how to reach it. |
<!-- pages:end -->
