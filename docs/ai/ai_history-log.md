---
description: The record of every step `SCRIPT:ai_run(sh)` was given: its text, your answer and its output; append-only, and out of the AI's reach.
order: 2
applies-to: `MACHINE:main`
---

# The history log

Applies to: `MACHINE:main`. Names: `DOC:docs_conventions`([../docs_conventions.md](../docs_conventions.md)).

## How it works

- `FILE:~/.local/state/ai_run/history.log` gets one entry for every step `SCRIPT:ai_run(sh)` is given: written **before** the step runs (its exact text, its fingerprint (sha256), your answer and how many seconds you took), then its output and exit code after. A refused step (hidden characters) and a discarded one (`d`) are logged too.
- **Append-only:** the file has the `chattr +a` flag, so nothing running as you can change or delete what's in it, only add. Removing the flag needs root. If the flag is ever missing, `SCRIPT:ai_run(sh)` says so in red before it asks.
- **Out of the AI's reach:** the folder is outside `Working`, the only folder the AI's container can see. The AI reads only `FILE:host/run.log` and the `next.sh.done-<stamp>.log` files, which hold the same output.
- **Backed up** with the rest of home by `APP:deja-dup` (its exclude list is empty).

## How to

- **Read it:** `less ~/.local/state/ai_run/history.log` (newest at the end: press `G`). Each entry starts with a line of `=====`, the time, the step's file name and its fingerprint.
- **Find a step:** search (`/`) for its stamp, e.g. `next.sh.done-20261218014127`, or its reply number, e.g. `reply 2042`.

## Where things are

| What | Where |
|---|---|
| The log | `FILE:~/.local/state/ai_run/history.log` |
| The frozen copies of steps while they're shown | `FOLDER:~/.local/state/ai_run/work` (deleted after each run) |

## When something goes wrong

- **`SCRIPT:ai_run(sh)` says the log is not append-only:** the flag was removed, which needs root. Find out which step did it before running anything else (the log itself shows every step). Put the flag back: `sudo chattr +a ~/.local/state/ai_run/history.log`.

## Why it's set up this way

- **A record the AI can't edit** (2026-12-14): the AI could be wrong or fooled, so the record of what it did can't depend on it. Logging before running means a step that tampers with things is itself on record.
- **Not yet:** a hash chain (each entry carrying the fingerprint of the one before) and a copy on `MACHINE:backup-server`, so that even a root change on `MACHINE:main` would show.
