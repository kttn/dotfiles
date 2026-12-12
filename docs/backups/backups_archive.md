---
description: How things no longer used are kept, in `FOLDER:~/archive`, one file each.
order: 11
applies-to: `MACHINE:main`
what: Things no longer used
kept-by: you, by hand
where-to: `FOLDER:~/archive`
when: when something is retired
if-fails: —
---

# The archive

Applies to: `MACHINE:main`.

## How it works

`FOLDER:~/archive` holds things that are no longer used but kept for reference:
- each is one file: `STAMP_name.tar.gz`, or for a git history `STAMP_name.bundle`; STAMP is when it was archived (`YYYYMMDDHHMMSS`);
- before the original is deleted, the archive is checked against the original: the number of files in the `.tar.gz` against the original's, or `git bundle verify` for a `.bundle`;
- nothing uses anything in `FOLDER:~/archive`.

Being inside home, `FOLDER:~/archive` goes to `MACHINE:backup-server` with `DOC:backups_deja-dup`([backups_deja-dup.md](backups_deja-dup.md)).

## How to

**Archive a folder:**
```
stamp=$(date +%Y%m%d%H%M%S)
tar -czf ~/archive/${stamp}_NAME.tar.gz -C PARENT NAME
tar -tzf ~/archive/${stamp}_NAME.tar.gz | grep -vc '/$'    # files in the archive
find PARENT/NAME -type f | wc -l                            # files in the original: must match
```
Then delete the original.

**Archive a repo's whole history:** `git -C REPO bundle create ~/archive/${stamp}_NAME.bundle --all`, then `git -C REPO bundle verify ~/archive/${stamp}_NAME.bundle`.

**Get something back:** `tar -xzf ~/archive/FILE.tar.gz -C /some/folder`; for a bundle, `git clone FILE.bundle NAME`.

## Where things are

| What | Where |
|---|---|
| The archive | `FOLDER:~/archive` |

## Why it's set up this way

- **One stamped file each:** easy to see what's there and when it was retired, and nothing in it changes.
