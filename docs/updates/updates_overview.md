---
description: How `MACHINE:main` stays up to date: the kinds of update, which update themselves, and how to do the rest.
applies-to: `MACHINE:main`
---

# Updates

Applies to: `MACHINE:main`. Names: `DOC:docs_conventions`([../docs_conventions.md](../docs_conventions.md)).

- **What each kind of update is:** `DOC:updates_kinds`([updates_kinds.md](updates_kinds.md)).
- **What updates itself, and when:** security updates, snaps, flatpaks, and the firmware check (`DOC:updates_automatic`([updates_automatic.md](updates_automatic.md))).
- **What you do by hand, and how you hear an update is due:** the other apt updates, restarts, firmware, a new Ubuntu release (`DOC:updates_by-hand`([updates_by-hand.md](updates_by-hand.md))).
- **One place to see everything waiting:** `SCRIPT:report_health(py)`, section "updates", emailed Sundays (`DOC:jobs-and-email_health-report`([../jobs-and-email/jobs-and-email_health-report.md](../jobs-and-email/jobs-and-email_health-report.md))).

<!-- pages:start -->
| Page | About |
|---|---|
| `DOC:updates_kinds`([updates_kinds.md](updates_kinds.md)) | What each kind of update or upgrade on `MACHINE:main` is, with the command for each; the words overlap in everyday use, the commands don't. |
| `DOC:updates_automatic`([updates_automatic.md](updates_automatic.md)) | Which updates install themselves on `MACHINE:main`, when, and how you'd know one failed. |
| `DOC:updates_by-hand`([updates_by-hand.md](updates_by-hand.md)) | The updates you do yourself on `MACHINE:main` (apt upgrades, restarts, firmware, a new Ubuntu release): how you hear they're due, and how to do each. |
<!-- pages:end -->
