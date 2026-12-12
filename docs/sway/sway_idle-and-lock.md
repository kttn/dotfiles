---
description: What happens on `MACHINE:main` when you leave it: the lock, the keyboard light, the screen turning off, and sleep.
order: 5
applies-to: `MACHINE:main`
---

# Idle and lock

Applies to: `MACHINE:main`.

## How it works

`APP:swayidle`, started at login, watches for no keyboard or mouse use:

| After | What happens |
|---|---|
| 5 minutes | the screen locks (`APP:swaylock`, black); the keyboard light turns off; the session counts as idle (so `SCRIPT:reminder_blink(sh)` stops reminding) |
| 5½ minutes | the screen turns off |
| any key or mouse move | the screen and keyboard light come back; the lock asks for your password |
| before sleep | the screen locks |

A locked screen doesn't stop jobs: the timers and `APP:deja-dup` run while the screen is locked or off.

## How to

**Lock now:** `KEY:Super+Ctrl+l`.

**Change the times:** the `exec login-only swayidle …` lines in `FILE:~/.config/sway/config` (seconds); then log out and in.

## Where things are

| What | Where |
|---|---|
| `APP:swayidle`'s settings | `FILE:~/.config/sway/config` |
