---
description: Bootable images of the whole disk of `MACHINE:main`, made by hand twice a week on two external SSDs.
order: 4
applies-to: `MACHINE:main`
what: The whole disk, bootable
kept-by: `APP:clonezilla`, by hand
where-to: `DRIVE:EXTERNAL:clonezilla-bootable-drive-1` and `-2`, one per night
when: Monday and Thursday overnight
if-fails: the log (`ALIAS:back`)
---

# Clonezilla: the whole disk

Applies to: `MACHINE:main`.

## How it works

`APP:clonezilla` makes an image of the whole disk of `MACHINE:main`, from which the disk can be put back exactly as it was, or `MACHINE:main` booted, if the disk dies. The images are made by hand from the `APP:clonezilla` USB stick:
- **Monday overnight** on one external drive, **Thursday overnight** on the other (`DRIVE:EXTERNAL:clonezilla-bootable-drive-1` and `DRIVE:EXTERNAL:clonezilla-bootable-drive-2`: `DOC:docs_conventions`([../docs_conventions.md](../docs_conventions.md#drives))), so there are always two images, on two drives, at most a few days apart;
- each image is checked the next day by booting from the image;
- each image and its check get a line in `FILE:$BACKUPS/user-maintained-clonezilla-backups-log.txt`.

`APP:clonezilla`'s own files (the zip and the changed live system on the stick) are kept in `FOLDER:$BACKUPS/clonezilla-usb-images`, for making a new stick.

## How to

**Make an image:** boot `MACHINE:main` from the `APP:clonezilla` stick, make the image on that night's SSD (Monday's or Thursday's), and the next day boot from the image to check it. Then add a line to the log: `ALIAS:back` opens it. (The step-by-step: TODO.)

**Restore the whole disk:** boot from the `APP:clonezilla` stick and restore the newest checked image. (The step-by-step: TODO.)

## Where things are

| What | Where |
|---|---|
| The log of images and checks | `FILE:$BACKUPS/user-maintained-clonezilla-backups-log.txt` (`ALIAS:back` opens it) |
| `APP:clonezilla`'s own files, for a new stick | `FOLDER:$BACKUPS/clonezilla-usb-images` |

## When something goes wrong

- **An image doesn't boot when checked:** make it again that night on the same SSD; until then the other SSD's image is the newest good one.
- **`SCRIPT:report_health(py)` says the log is old:** an image was missed; make one on the next Monday or Thursday.

## Why it's set up this way

- **Two SSDs, alternating:** if one drive or one image is bad, the other is at most a few days older.
