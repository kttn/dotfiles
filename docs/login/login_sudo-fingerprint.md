---
description: sudo on `MACHINE:main` takes a fingerprint in terminal windows and the password only on a text console; how to use the backup, and how to change it back.
order: 3
applies-to: `MACHINE:main`
---

# sudo by fingerprint

Applies to: `MACHINE:main`. Names: `DOC:docs_conventions`([../docs_conventions.md](../docs_conventions.md)).

## Change it back to the password (if the reader breaks, or you want the old way)

1. Press **Ctrl+Alt+F3**: a text login screen.
2. Log in with your username and your password.
3. Type: `sudo cp /etc/pam.d/sudo.orig-1850 /etc/pam.d/sudo` (on a console, sudo goes straight to your password).
4. Go back to the desktop: **Ctrl+Alt+F2** (Ctrl+Alt+F1 is the login screen).

sudo then takes the password everywhere again, as before 2026-12-16. Nothing else needs undoing.

## How it works

- **In a terminal window, sudo takes a fingerprint:** touch the reader with any enrolled finger: right index, right thumb, left index, left thumb. Three tries or 30 seconds, then it refuses.
- **On a text console (Ctrl+Alt+F3 to F6), sudo goes straight to the password**, skipping the reader: the backup, if the reader breaks.
- **So a terminal window asking for your password for sudo is fake:** press Ctrl+C. (A fake prompt can't capture a fingerprint, but it could capture a typed password.)
- **sudo asks every time** (`FILE:/etc/sudoers.d/ai-run-every-time`, `timestamp_timeout=0`): each sudo takes a touch; an earlier touch is never reused.
- **Unchanged:** your login, the lock screen, KeePassXC, and the password windows some apps open (Timeshift's, other pkexec/polkit windows).

## How to

**Add or change a finger:** as root, on a console or in an `ai_run` root step (polkit refuses it from a terminal window): `sudo fprintd-enroll -f FINGER nick` (FINGER: e.g. `left-index-finger`, `right-thumb`; touch the reader until it says completed; "enroll-duplicate" means those touches matched a finger already enrolled). `fprintd-list nick` shows the enrolled ones; `sudo fprintd-delete nick` removes all.

**Turn the fingerprint back on after changing it back:** ask for the step again (it is the change from reply 1850 in LinuxSetupRejig), or copy the fingerprint version of `FILE:/etc/pam.d/sudo` from below.

## Where things are

| What | Where |
|---|---|
| How sudo logs you in (fingerprint version) | `FILE:/etc/pam.d/sudo` |
| The original (password) version | `FILE:/etc/pam.d/sudo.orig-1850` |
| sudo asks every time | `FILE:/etc/sudoers.d/ai-run-every-time` |
| The fingerprint service | `fprintd` (packages `fprintd`, `libpam-fprintd`); reader: Synaptics 06cb:00bd |
| The reader kept ready (fprintd never stops on its own; no USB power saving for the reader) | `FILE:/etc/systemd/system/fprintd.service.d/no-timeout.conf`, `FILE:/etc/udev/rules.d/50-fingerprint-no-autosuspend.rules` |

The fingerprint lines in `FILE:/etc/pam.d/sudo` (a console skips the next two lines, straight to the password; anywhere else, the reader or nothing):

```
auth  [success=2 default=ignore]     pam_succeed_if.so quiet tty =~ /dev/tty*
auth  [success=done default=ignore]  pam_fprintd.so max-tries=3 timeout=30
auth  requisite                      pam_deny.so
@include common-auth
```

## When something goes wrong

- **The reader stops working** (sudo in a terminal says "Sorry, try again" three times at once; `fprintd-verify` says "No devices available"; `journalctl -u fprintd` says "endpoint stalled"): its USB connection got stuck (happened 2026-12-16). Reset it from a console (Ctrl+Alt+F3, log in):
  `sudo sh -c 'for d in /sys/bus/usb/devices/*; do [ "$(cat $d/idProduct 2>/dev/null)" = 00bd ] && { echo 0 > $d/authorized; sleep 1; echo 1 > $d/authorized; echo "reset $d"; }; done'`
  then back to the desktop (Ctrl+Alt+F2) and `fprintd-verify`. If that fails, shut down fully (not restart), wait 10 seconds, start again. If it keeps failing, change back (top of this page).
- **sudo in a terminal says "Sorry, try again" or refuses at once:** the fingerprint wasn't read; try another enrolled finger, or use a console.
- **You can't get sudo anywhere** (reader broken and the console password refused): boot into recovery mode (hold Shift at start, "Advanced options", "recovery mode", "root"), then `cp /etc/pam.d/sudo.orig-1850 /etc/pam.d/sudo`.

## Why it's set up this way

- **Fingerprint in terminals, password only on the console** (2026-12-16, Q161, Nick: "make it FOOLproof"): any program, including a step an AI wrote, can print text that looks like a sudo prompt and keep what you type. A fingerprint can't be captured and replayed, and a console can't be faked from a terminal window. Set up with a 10-minute undo timer, tested before it was kept.
- **sudo asks every time:** sudo used to reuse an authentication for 15 minutes, so a later command (or step) could use root without asking.
