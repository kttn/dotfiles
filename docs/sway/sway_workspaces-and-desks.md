---
description: Workspaces on `MACHINE:main`, which apps open where, and desks (a set of windows for one task, started together).
order: 7
applies-to: `MACHINE:main`
---

# Workspaces and desks

Applies to: `MACHINE:main`.

## How it works

**Workspaces 1–10**, on `KEY:Super+<number>`; `KEY:Super+Tab` goes back to the previous one. `KEY:Super+Shift+<number>` moves a window there.

**Where apps open:** two rules. Every `APP:firefox` window opens on workspace 2 (`assign [app_id="firefox_firefox"] workspace number 2`). `APP:deja-dup`'s window opens on its own named workspace, "backups"; you stay where you are, and the workspace shows in the bar (`assign [app_id="org.gnome.DejaDup"] workspace backups`; Nick, 2026-12-14: not taken there). Every other window opens on the workspace you're on.

**Desks:** a desk is a set of windows for one task, opened together on one workspace by a `desk_<name>` command. Now one: `SCRIPT:desk_sicp(sh)`, on workspace 9 ("9:sicp"): the SICP book (PDF) in `APP:zathura`, `APP:firefox` with its own profile (`sicp`, a separate instance, so the workspace-2 rule doesn't move it), and the notes in `APP:nvim`. Running it again doesn't open second copies.

## How to

**Start a desk:** `KEY:Super+c`, type `desk`, Enter; or run `desk_sicp`.

## Where things are

| What | Where |
|---|---|
| The workspace keys and the `assign` rules | `FILE:~/.config/sway/config` |
| The desks | `FOLDER:$HOME_SCRIPTS/desks` |
