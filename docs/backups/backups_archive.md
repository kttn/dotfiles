---
description: How things no longer used are kept, in `FOLDER:$ARCHIVE`, one file each.
order: 11
applies-to: `MACHINE:main`
what: Things no longer used
kept-by: you, by hand
where-to: `FOLDER:$ARCHIVE`
when: when something is retired
if-fails: —
---

# The archive

Applies to: `MACHINE:main`.

## How it works

`FOLDER:$ARCHIVE` holds things that are no longer used but kept for reference:
- each is one file: `<stamp>_<name>.tar.gz`, or for a git history `<stamp>_<name>.bundle`; `<stamp>` is when it was archived (`YYYYMMDDHHMMSS`);
- before the original is deleted, the archive is checked against the original: the number of files in the `.tar.gz` against the original's, or `git bundle verify` for a `.bundle`;
- nothing uses anything in `FOLDER:$ARCHIVE`.

Being inside home, `FOLDER:$ARCHIVE` goes to `MACHINE:backup-server` with `DOC:backups_deja-dup`([backups_deja-dup.md](backups_deja-dup.md)).

## How to

**Archive a folder:**
```
stamp=$(date +%Y%m%d%H%M%S)
tar -czf $ARCHIVE/${stamp}_<name>.tar.gz -C <parent> <name>
tar -tzf $ARCHIVE/${stamp}_<name>.tar.gz | grep -vc '/$'    # files in the archive
find <parent>/<name> -type f | wc -l                            # files in the original: must match
```
Then delete the original.

**Archive a repo's whole history:** `git -C <repo> bundle create $ARCHIVE/${stamp}_<name>.bundle --all`, then `git -C <repo> bundle verify $ARCHIVE/${stamp}_<name>.bundle`.

**Get something back:** `tar -xzf $ARCHIVE/<file>.tar.gz -C /some/folder`; for a bundle, `git clone <file>.bundle <name>`.

## Where things are

| What | Where |
|---|---|
| The archive | `FOLDER:$ARCHIVE` |

## Why it's set up this way

- **One stamped file each:** easy to see what's there and when it was retired, and nothing in it changes.
