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
- each is one file: `<stamp>_<name>.tar.gz`, or for a git history `<stamp>_<name>.bundle`; `<stamp>` is when it was archived (`YYYYMMDDHHMMSS`);
- before the original is deleted, the archive is checked against the original: the number of files in the `.tar.gz` against the original's, or `git bundle verify` for a `.bundle`;
- nothing uses anything in `FOLDER:~/archive`.

Being inside home, `FOLDER:~/archive` goes to `MACHINE:backup-server` with `DOC:backups_deja-dup`([backups_deja-dup.md](backups_deja-dup.md)).

## How to

**Archive a folder:**
```
stamp=$(date +%Y%m%d%H%M%S)
tar -czf ~/archive/${stamp}_<name>.tar.gz -C <parent> <name>
tar -tzf ~/archive/${stamp}_<name>.tar.gz | grep -vc '/$'    # files in the archive
find <parent>/<name> -type f | wc -l                            # files in the original: must match
```
Then delete the original.

**Archive a repo's whole history:** `git -C <repo> bundle create ~/archive/${stamp}_<name>.bundle --all`, then `git -C <repo> bundle verify ~/archive/${stamp}_<name>.bundle`.

**Get something back:** `tar -xzf ~/archive/<file>.tar.gz -C /some/folder`; for a bundle, `git clone <file>.bundle <name>`.

## Where things are

| What | Where |
|---|---|
| The archive | `FOLDER:~/archive` |

## Why it's set up this way

- **One stamped file each:** easy to see what's there and when it was retired, and nothing in it changes.
