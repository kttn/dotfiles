---
description: The home network and what each machine lets in: the firewalls, SSH between the machines, and what listens where.
applies-to: `MACHINE:main`, `MACHINE:backup-server`
---

# Network and security

Applies to: `MACHINE:main`, `MACHINE:backup-server`. Names: `DOC:docs_conventions`([../docs_conventions.md](../docs_conventions.md)).

- **The home network** is `10.0.0.0/24`: `MACHINE:main` is `10.0.0.2`, `MACHINE:backup-server` is `10.0.0.3`.
- **Each machine's firewall lets in only the home network** (and KDE Connect on `MACHINE:main`), and what listens on each machine, with why: `DOC:network_firewall-and-ports`([network_firewall-and-ports.md](network_firewall-and-ports.md)).
- **Secrets, and what protects them:** `DOC:secrets_overview`([../secrets/secrets_overview.md](../secrets/secrets_overview.md)). **What an AI may do on the machines:** `DOC:ai_overview`([../ai/ai_overview.md](../ai/ai_overview.md)).

<!-- pages:start -->
| Page | About |
|---|---|
| `DOC:network_firewall-and-ports`([network_firewall-and-ports.md](network_firewall-and-ports.md)) | Both machines' firewalls (`APP:ufw`): what each lets in and why; SSH between the machines; and what listens on each machine. |
<!-- pages:end -->
