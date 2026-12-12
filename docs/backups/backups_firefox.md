---
description: Each Firefox profile's bookmarks, settings and extension list, every night.
order: 5
applies-to: `MACHINE:main`
what: `APP:firefox` bookmarks and settings
kept-by: `SCRIPT:backup_firefox(py)`
where-to: `FOLDER:$BACKUPS/firefox`
when: nightly 00:30 (`TIMER:backup_firefox`)
if-fails: email
---

# Firefox

Applies to: `MACHINE:main`.

## How it works

`TIMER:backup_firefox` starts `SCRIPT:backup_firefox(py)` every night at 00:30. For each `APP:firefox` profile, `SCRIPT:backup_firefox(py)` copies the profile's bookmark backups, settings and list of extensions into `FOLDER:$BACKUPS/firefox/YYYY-MM-DD/<profile>`, and a safe copy of its bookmarks-and-history file (`places.sqlite`) into `FOLDER:$BACKUPS/firefox/latest/<profile>`. Dated folders older than 60 days are deleted. Passwords are not copied: Firefox Sync and `APP:keepassxc` hold the passwords.

## How to

**Get bookmarks back:** `APP:firefox` → Bookmarks → Manage bookmarks → Import and Backup → Restore → Choose File, and pick a `.jsonlz4` file from that night's folder.

**Back up now:** `backup_firefox`.

## Where things are

| What | Where |
|---|---|
| `SCRIPT:backup_firefox(py)` | `FOLDER:$HOME_SCRIPTS/backups/firefox` |
| The backups | `FOLDER:$BACKUPS/firefox` |
| Each run's log | `FILE:~/.local/state/logs/backup_firefox.log` |

## When something goes wrong

- **A failure email:** the email ends with the error; the full log is `FILE:~/.local/state/logs/backup_firefox.log`.

## Why it's set up this way

- **On top of Firefox Sync:** Sync copies changes, deletions included; dated copies can bring back what was deleted.
