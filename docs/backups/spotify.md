---
description: Liked Songs and every Spotify playlist, in order, every night.
order: 6
applies-to: `MACHINE:main`
what: Spotify playlists
kept-by: `SCRIPT:backup_spotify(py)`
where-to: `FOLDER:$BACKUPS/spotify`
when: nightly 00:00 (`TIMER:backup_spotify`)
if-fails: email
---

# Spotify

Applies to: `MACHINE:main`.

## How it works

`TIMER:backup_spotify` starts `SCRIPT:backup_spotify(py)` every night at 00:00. `SCRIPT:backup_spotify(py)` saves Liked Songs and every playlist, in order, with Spotify's IDs and links and each track's ISRC (the code that identifies a recording on any service), as JSON and as numbered lists, in one dated folder per run in `FOLDER:$BACKUPS/spotify`.

## How to

**Back up now:** `backup_spotify`.

## Where things are

| What | Where |
|---|---|
| `SCRIPT:backup_spotify(py)` | `FOLDER:$HOME_SCRIPTS/backups/spotify` (with its README) |
| The backups | `FOLDER:$BACKUPS/spotify` |
| Each run's log | `FILE:~/.local/state/logs/backup_spotify.log` |

## When something goes wrong

- **A failure email:** most often the Spotify login has expired. The login is kept in `FILE:~/.local/state/backup_spotify/secrets_token` (made on the first run, never in git); `SCRIPT:backup_spotify(py)`'s README says what to do.

## Why it's set up this way

- **ISRCs kept:** a playlist can be rebuilt on another service from them.
