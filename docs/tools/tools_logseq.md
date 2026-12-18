---
description: `APP:logseq` on `MACHINE:main`: where its notes are, how they're kept safe, and its plugins.
order: 3
applies-to: `MACHINE:main`
---

# Logseq

Applies to: `MACHINE:main`. Names: `DOC:docs_conventions`([../docs_conventions.md](../docs_conventions.md)).

## How it works

**The notes (its "graph")** are plain files in `FOLDER:~/git_controlled/my_notes/logseq`, inside `REPO:my_notes`. They're kept safe the way that repo is: committed by you, snapshotted nightly (`DOC:backups_git`([../backups/backups_git.md](../backups/backups_git.md))), and in every backup of home.

**Its own git is off:** `APP:logseq` can commit the graph by itself; that's turned off, so only `REPO:my_notes` keeps the history. The histories it had made are in `FILE:~/archive/20261211035729_logseq-own-git-histories.tar.gz`.

**Plugins:** two are loaded from your own copies in `FOLDER:~/git_controlled/programs/logseq-plugins/` (`top-parent-display`, `fuzzy-search`); the rest, and the theme, from `FOLDER:~/.logseq/plugins`.

**Its settings** are in `FOLDER:~/.logseq` (`FILE:preferences.json` names the plugins and the theme).

## How to

- **Open it:** `KEY:Super+d`, type `logseq`.

## Where things are

| What | Where |
|---|---|
| The notes | `FOLDER:~/git_controlled/my_notes/logseq` |
| Your plugins | `FOLDER:~/git_controlled/programs/logseq-plugins/` |
| Its settings and other plugins | `FOLDER:~/.logseq` |

## Why it's set up this way

- **Its own git off** (2026-12-11): the graph's files were already in `REPO:my_notes`' commits, and its auto-commit had stopped in July 2026; one history, kept by `REPO:my_notes` and its nightly snapshots, is enough. The `.git` pointer files inside `REPO:my_notes` went at the same time.
