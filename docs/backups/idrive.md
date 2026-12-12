---
description: IDrive's cloud backup; whether `APP:idrive` works hasn't been checked yet.
order: 10
applies-to: `MACHINE:main`
what: not checked yet
kept-by: `APP:idrive`
where-to: IDrive's cloud
when: continuous
if-fails: not checked yet
---

# IDrive

Applies to: `MACHINE:main`.

## How it works

`APP:idrive`'s client is installed in `FOLDER:/opt/IDriveForLinux`, and its system service (`SERVICE:idrivecron`) runs. What `APP:idrive` backs up, and whether `APP:idrive`'s backups succeed, hasn't been checked yet (TODO).

## Where things are

| What | Where |
|---|---|
| `APP:idrive`'s client | `FOLDER:/opt/IDriveForLinux` (`ALIAS:idrive` opens it) |
