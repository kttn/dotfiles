---
description: `SCRIPT:sway-test(sh)`: a second sway in a window, for trying config changes without logging out.
order: 6
applies-to: `MACHINE:main`
---

# sway-test

Applies to: `MACHINE:main`.

## How it works

`KEY:Super+n` runs `SCRIPT:sway-test(sh)`: a second sway, inside a window, started as a login (`bash -lc sway`) with `ENV:$SWAY_TEST` set. While the test sway runs, your sway goes into the `passthrough` mode, so every key reaches the test sway.
- The test sway reads the same `FILE:~/.config/sway/config`, so a change can be tried before logging out.
- The `exec login-only` lines do nothing inside the test sway (`SCRIPT:login-only(sh)`), so no second copies of startup programs start; startup lines can't be tested this way (`DOC:login_startup`([../login/login_startup.md](../login/login_startup.md))).

## How to

**Try a config change:** edit `FILE:~/.config/sway/config`, `KEY:Super+n`, try the change in the window.

**End the test:** inside the test sway, `KEY:Super+Shift+e`, then y. Keys come back to your sway; if not, `KEY:Super+Escape`.

## Where things are

| What | Where |
|---|---|
| `SCRIPT:sway-test(sh)` | `FOLDER:$HOME_SCRIPTS/sway/sway-test` |
