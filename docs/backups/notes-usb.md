---
description: Copies the notes and the KeePass file to a USB stick you pick, by hand.
order: 9
applies-to: `MACHINE:main`
what: The notes and the `APP:keepassxc` file
kept-by: `SCRIPT:backup_notes-usb(sh)`, by hand
where-to: a USB stick you pick
when: when you run it
if-fails: shown in the terminal
---

# Notes to a USB stick

Applies to: `MACHINE:main`.

## How it works

`SCRIPT:backup_notes-usb(sh)` lists the USB drives plugged in, asks which drive to use, mounts that drive (asking for your sudo password), copies the notes (`ENV:$SECOND_BRAIN`) and the `APP:keepassxc` file (`ENV:$KEEPASS_FILE`) onto the drive, then unmounts the drive so the stick can be pulled out.

## How to

**Copy now:** plug in the stick, run `backup_notes-usb`, pick the stick.

## Where things are

| What | Where |
|---|---|
| `SCRIPT:backup_notes-usb(sh)` | `FOLDER:$HOME_SCRIPTS/backups/notes-usb` |

## When something goes wrong

- **The stick isn't listed:** check that the stick shows in `lsblk`; `SCRIPT:backup_notes-usb(sh)` lists USB disks only.

## Why it's set up this way

- **A copy that's not on any network:** if `MACHINE:main`, `MACHINE:backup-server` and GitHub were all lost, the notes and the passwords are still on the stick.
