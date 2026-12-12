---
description: How `MACHINE:main` sends email (failure emails, the weekly report): `PACKAGE:msmtp` through your Gmail account, with the password kept out of every file.
order: 3
applies-to: `MACHINE:main`
---

# Email: how mail leaves the machine

Applies to: `MACHINE:main`.

## How it works

1. A script sends mail with the `mail` command (`PACKAGE:mailutils`), as `SCRIPT:run-job(sh)` and `SCRIPT:report_health(py)` do.
2. `mail` hands the message to `/usr/sbin/sendmail`, which on `MACHINE:main` is `PACKAGE:msmtp`.
3. `PACKAGE:msmtp` sends the message through Gmail's server, logged in as your Gmail account, with a Gmail **app password** (a password Gmail makes for one program, which can be revoked on its own).
4. `PACKAGE:msmtp` writes each send to `FILE:~/.msmtp.log`: the time, the recipient, Gmail's answer and the exit code.

**Where the mail goes:** `ENV:$REPORT_EMAIL`, set in `FILE:~/.config/shell-config/env`.

**The password is in no config file:** `FILE:~/.msmtprc` (mode 600, kept by `APP:chezmoi` as a copy) has a `passwordeval` line, which reads the app password from `FILE:$SECRETS_DIR/secrets_msmtp` at the moment of sending. `FILE:$SECRETS_DIR/secrets_msmtp` is never in git and never shown; `DOC:secrets_where`([../secrets/secrets_where.md](../secrets/secrets_where.md)) says how secrets are kept.

## How to

**See whether an email left:** `tail ~/.msmtp.log`. A line ending `exitcode=EX_OK` means Gmail accepted the message.

**Send a test:** `echo test | mail -s "test from $(hostname)" "$REPORT_EMAIL"`, then check `FILE:~/.msmtp.log` and your inbox.

**Change the app password:** make a new app password in your Google account (Security → App passwords), put it in `FILE:$SECRETS_DIR/secrets_msmtp` (the only thing in that file), keep a copy in `APP:keepassxc`, and revoke the old one in Google.

## Where things are

| What | Where |
|---|---|
| `PACKAGE:msmtp`'s settings | `FILE:~/.msmtprc` (in `REPO:dotfiles` as `private_dot_msmtprc`) |
| The app password | `FILE:$SECRETS_DIR/secrets_msmtp` (never in git) |
| Each send | `FILE:~/.msmtp.log` |
| Where mail goes | `ENV:$REPORT_EMAIL` in `FILE:~/.config/shell-config/env` |

## When something goes wrong

- **`FILE:~/.msmtp.log` shows `EX_OK` but the email isn't in your inbox:** look in Gmail's Junk (Spam); if it's there, mark it "Not spam" so the next ones arrive in the inbox.
- **`FILE:~/.msmtp.log` shows an authentication error:** the app password was revoked or changed; make a new one (above).
- **Nothing in `FILE:~/.msmtp.log` for a failed job:** the job's log says whether `SCRIPT:run-job(sh)` tried to send (`DOC:jobs-and-email_run-job`([jobs-and-email_run-job.md](jobs-and-email_run-job.md))).

## Why it's set up this way

- **An app password read at send time** (2026-12-06): the password used to sit in `FILE:~/.msmtprc` itself; now `FILE:~/.msmtprc` can be in git, and the password is in one file with the other secrets.
