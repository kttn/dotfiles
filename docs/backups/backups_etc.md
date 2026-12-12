---
description: An encrypted copy of `FOLDER:/etc` (the system's settings), made by hand; `PACKAGE:etckeeper` also keeps `FOLDER:/etc` in git.
order: 8
applies-to: `MACHINE:main`
what: `FOLDER:/etc`, encrypted
kept-by: `SCRIPT:backup_etc(sh)`, by hand
where-to: `FOLDER:$BACKUPS/etc`
when: when you run it
if-fails: shown in the terminal
---

# /etc: the system's settings

Applies to: `MACHINE:main`.

## How it works

Two things keep `FOLDER:/etc`:
- **`SCRIPT:backup_etc(sh)`**, run by hand: packs `FOLDER:/etc` into a `.tar.gz`, checks the `.tar.gz`, and encrypts the `.tar.gz` with gpg and a passphrase, into `FOLDER:$BACKUPS/etc`. `SCRIPT:backup_etc(sh)` asks for your sudo password and for the passphrase. Being inside home, the encrypted copy goes to `MACHINE:backup-server` with `DOC:backups_deja-dup`([backups_deja-dup.md](backups_deja-dup.md)).
- **`PACKAGE:etckeeper`** keeps `FOLDER:/etc` in git on `MACHINE:main` (`FOLDER:/etc/.git`): `PACKAGE:etckeeper` commits after every apt run and once a day. `FOLDER:/etc` is never pushed anywhere unencrypted.

## How to

**Make a copy now:** `backup_etc`.

**Restore from a copy:** `gpg -d <file>.tar.gz.gpg | sudo tar -xz -C /some/folder`, then copy back what you need.

**See what changed in `FOLDER:/etc`:** `sudo git -C /etc log --stat`.

## Where things are

| What | Where |
|---|---|
| `SCRIPT:backup_etc(sh)` | `FOLDER:$HOME_SCRIPTS/backups/etc` |
| The encrypted copies | `FOLDER:$BACKUPS/etc` (`ENV:$ETC_BACKUPS`) |
| `PACKAGE:etckeeper`'s history | `FOLDER:/etc/.git` |

## When something goes wrong

- **The passphrase is lost:** the copies can't be opened; make a new one with a new passphrase, kept in `APP:keepassxc`.

## Why it's set up this way

- **Encrypted:** `FOLDER:/etc` holds system secrets (Wi-Fi passwords, keys), so a copy leaves `MACHINE:main` only encrypted.
