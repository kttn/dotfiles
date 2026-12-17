---
description: What happens from the login screen to a working desktop on `MACHINE:main`: the session, the env vars, and every program started at login.
applies-to: `MACHINE:main`
---

# Login and start-up

Applies to: `MACHINE:main`. Names: `DOC:docs_conventions`([../docs_conventions.md](../docs_conventions.md)).

1. `APP:gdm` shows the login screen; you type your password (`DOC:login_session`([login_session.md](login_session.md))).
2. The session "Sway (login shell)" starts sway through a login shell, so `FILE:~/.profile` and the env vars are read first (`DOC:login_session`([login_session.md](login_session.md))).
3. sway starts the programs in the `exec` lines of `FILE:~/.config/sway/config`, each through `SCRIPT:login-only(sh)` (`DOC:login_startup`([login_startup.md](login_startup.md))).
4. Services that don't need a login (the timers, `APP:syncthing`) are already running since boot (linger).

<!-- pages:start -->
| Page | About |
|---|---|
| `DOC:login_session`([login_session.md](login_session.md)) | The login screen, the sway session entry, how env vars reach sway and everything sway starts, and logging out. |
| `DOC:login_startup`([login_startup.md](login_startup.md)) | Every program sway starts at login on `MACHINE:main`, what each is for, and how to add or remove one. |
| `DOC:login_sudo-fingerprint`([login_sudo-fingerprint.md](login_sudo-fingerprint.md)) | sudo on `MACHINE:main` takes a fingerprint in terminal windows and the password only on a text console; how to use the backup, and how to change it back. |
<!-- pages:end -->
