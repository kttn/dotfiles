---
description: How `APP:nvim` saves on `MACHINE:main`: auto-save, undo kept across sessions, swap files and their handler, and secret files that leave no copies.
order: 2
applies-to: `MACHINE:main`
---

# Saving, undo and swap files

Applies to: `MACHINE:main`.

## How it works

**Auto-save:** `APP:nvim` writes the file when you leave insert mode and when the text changes, for any file with a name.

**Undo across sessions:** the undo history of each file is kept in `FOLDER:~/.local/state/nvim/undo`, so `u` works after closing and reopening the file.

**Leaving without keeping changes** (auto-save has already written the changes):
- `Space u o` puts the file back as it was when you opened the file (and writes that version);
- `Space a t` turns auto-save off for that file; then `:q!` leaves without saving, as usual.

**Swap files** are on, with a handler, so the same file can't be edited in two places by mistake:
- a file open in another running `APP:nvim` opens read-only, with a message;
- a swap file left by a closed `APP:nvim` with nothing unsaved in the swap file is deleted without asking;
- a swap file left by a crash in the middle of an edit still asks what to do (recover or delete).

**Secret files leave no copies:** for any file in `FOLDER:$SECRETS_DIR` or named `secrets_*`, `FILE:~/.config/nvim/plugin/secrets.lua` turns off the swap file, the undo file and the backup, and stops `APP:nvim` writing its history file (registers, search and command history) for that session. A secret copied to the system clipboard (`"+y`) still lands in `APP:copyq`'s history.

**The system clipboard:** `"+y` yanks to the system clipboard and `"+p` pastes from the system clipboard; plain `y` and `p` stay inside `APP:nvim`.

## Where things are

| What | Where |
|---|---|
| Auto-save, swap handler, undo settings | `FILE:~/.config/nvim/init.lua` |
| Undo history | `FOLDER:~/.local/state/nvim/undo` |
| Swap files | `FOLDER:~/.local/state/nvim/swap` |
| The secrets rule | `FILE:~/.config/nvim/plugin/secrets.lua` |

## Why it's set up this way

- **Auto-save** (2026-12-05): nothing lost to a forgotten `:w`.
- **Swap files kept, with a handler** (2026-12-07): swap files are what stop two editors overwriting each other; the handler removes the questions that don't matter.
