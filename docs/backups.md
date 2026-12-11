# Backups

What on this laptop (the t490) is backed up, where to, how often, how you'd know it failed, and how to get things back.

## At a glance

| What | Kept by | Where to | When | If it fails |
|---|---|---|---|---|
| All of home (`~`) | Déjà Dup, run by `backup_deja-dup` | the t430 server (`nserv@10.0.0.3`, over sftp) | nightly 03:30 | email; health report |
| The system (not home) | Timeshift | the laptop's own disk (`/timeshift`) | hourly | health report |
| Every git repo in `~/git_controlled` | `backup_git` | GitHub, branch `backup/nightly` | nightly 02:00 | email; health report |
| The whole disk, bootable | Clonezilla, by hand | two USB images | now and then | the log (`back`) |
| Firefox bookmarks and settings | `backup_firefox` | `~/backups/firefox/` | nightly 00:30 | email |
| Spotify playlists | `backup_spotify` | `~/backups/spotify/` | nightly 00:00 | email |
| What's installed | `backup_package-lists` | `~/backups/package-lists/` | nightly 01:00 | email |
| `/etc`, encrypted | `backup_etc`, by hand | `~/backups/etc/` | when you run it | — |
| Notes and the KeePass file | `backup_notes-usb`, by hand | a USB stick you pick | when you run it | — |
| (unknown) | IDrive | IDrive's cloud | continuous | not checked yet |

Anything in `~/backups/` and `~/archive/` is inside home, so Déjà Dup carries it to the server too.

**How you know it's working:** every nightly job runs through `run-job`, which logs it and **emails you only when it fails**. The health report (`report_health`, emailed Sundays) lists the age of each backup and any job that failed. Failure emails come from your Gmail account through msmtp; if they don't show up, look in Junk.

## How it works

### Home: Déjà Dup

Déjà Dup backs up all of home, minus caches, to the server on the t430. The backups are incremental (each night saves only what changed) and not encrypted.

Déjà Dup's own "daily" schedule is **off**. A timer runs `backup_deja-dup` at 03:30 instead, because:
- its own schedule drifts (about a day after the last backup, not a set time);
- when it fails it says nothing. Under sway it failed every night from 2026-12-06 to 12-10, and there was no backup at all from 2026-11-06 to 12-09, unnoticed.

`backup_deja-dup` starts Déjà Dup's normal backup, waits for it, and fails (so you get an email) if Déjà Dup didn't record a new backup. Déjà Dup needs you **logged in** (it opens a window); a locked or dark screen is fine. If nobody is logged in at 03:30, the run fails and says so, and the timer doesn't retry until the next night.

What to back up, the destination, and restoring are all still set in Déjà Dup's own window.

### The system: Timeshift

Timeshift takes snapshots of the system (not home) every hour, kept on the same disk. They protect against a bad update or a broken setting, not against the disk dying. Open it with **Super+Shift+t** (or Super+d, "Timeshift"); it asks for your password in a small window first. Its own launcher doesn't work under sway, so all three ways run `timeshift-open`.

### Git repos: backup_git

Every repo in `~/git_controlled` is saved each night at 02:00 as a **snapshot**: a commit of everything in it as it is, including half-finished work, on a separate branch, `backup/nightly`, then pushed to GitHub.

- **Your own branch is never touched.** The snapshot is made separately, so `main`, its history and `git status` stay exactly as you left them. `main` on GitHub moves only when you commit by hand (and `backup_git` pushes it if you forgot).
- Nothing changed since the last snapshot: no new snapshot.
- A changed file over 10 MB, or one that looks like it holds a token or private key, stops that repo's snapshot and names the file. The other repos carry on.
- Settings per repo: `scripts/backups/git/repos.conf`. Left out now: `aliases+envvars` (being retired) and `logs` (stops being a repo).
- Adding a repo: make a link to it in `~/git_controlled`. A new GitHub repo has to be created on GitHub's website (the `gh` login can push to every repo but can't create one).

This is the rule for every repo (`principles.md`, Backups).

### The whole disk: Clonezilla

Two bootable Clonezilla images of the whole laptop, made by hand from a USB stick. Each is checked by booting it the next day, and noted in `~/backups/user-maintained-clonezilla-backups-log.txt` (`back` opens it). The Clonezilla stick's image files are in `~/backups/clonezilla-usb-images/`.

### Smaller ones

- **Firefox** (`backup_firefox`): each profile's bookmark backups, settings and extension list into `~/backups/firefox/DATE/`, and the full bookmarks-and-history file into `latest/`. No passwords (Firefox Sync and KeePass hold those). Dated folders older than 60 days are removed.
- **Spotify** (`backup_spotify`): Liked Songs and every playlist, in order, with Spotify's IDs.
- **Package lists** (`backup_package-lists`): what's installed (apt, snap, pip), the crontab and the timers, so the machine can be rebuilt.
- **`/etc`** (`backup_etc`): an encrypted copy (tar, then gpg with a passphrase). By hand for now. `/etc` is also kept in git on the laptop by etckeeper, which commits after every update.
- **Notes to USB** (`backup_notes-usb`): copies the notes and the KeePass file to a USB stick you pick, then unmounts it.

### Archive

`~/archive/` holds retired things kept for reference, one `STAMP_name.tar.gz` each (the old `programs`, Logseq's old autosave histories, old scripts). Each was checked against the original before the original was removed.

## How to

**Get a file back from last night (home):** open Déjà Dup (Super+d, "Backups") → Restore, pick the date, pick the files.

**Get a file back from a repo's snapshot:** in that repo,
```
git checkout backup/nightly -- path/to/file
```
That puts last night's version in place (your branch isn't changed; commit it if you want to keep it). To look first: `git show backup/nightly:path/to/file`, or open the `backup/nightly` branch on GitHub. `git log backup/nightly` lists the nights.

**Undo a bad system update:** Super+Shift+t → pick a snapshot from before it → Restore.

**Run a backup now:** `backup_deja-dup`, `backup_git` (or `backup_git my_notes` for one repo), `backup_firefox`... Or Super+t, pick the job, Ctrl+R.

**See whether last night's backups ran:** Super+t (each job's last run and result), or `report_health`.

**Make a Clonezilla image:** boot the Clonezilla stick and make the image as usual; boot the image the next day to check it, and add a line to the log (`back`). (The step-by-step isn't written down yet: TODO.)

## Where things are

| | |
|---|---|
| Job logs | `~/.local/state/logs/NAME.log` (and `NAME.last`: the last run's time and exit code) |
| Timers | `scripts/jobs/timers/` (Super+t lists them) |
| `backup_git` settings | `scripts/backups/git/repos.conf` |
| Déjà Dup settings | its window; `gsettings list-recursively org.gnome.DejaDup` |
| Déjà Dup's history | `~/.cache/deja-dup/` (one file per backup) |
| Timeshift settings, logs | `/etc/timeshift/timeshift.json`, `/var/log/timeshift/` |
| Sent emails | `~/.msmtp.log` (each email and Gmail's answer) |
| Backups made on the laptop | `~/backups/` (one folder per source; `$BACKUPS`) |
| Retired things | `~/archive/` |

## When something goes wrong

- **A failure email:** it names the job and ends with its last output. The full log: `~/.local/state/logs/NAME.log`.
- **`backup_deja-dup` failed, "no logged-in session":** you were logged out at 03:30. Run `backup_deja-dup` once you're back.
- **`backup_deja-dup` failed, "ended without recording a new backup":** the server may have been off or unreachable. Its own messages: `journalctl --user -t deja-dup`. Open Déjà Dup and "Back Up Now" to see the error.
- **`backup_git` failed for one repo:** the email names the repo and why (a big file, a token-like file, mid-merge, a push refused). Fix that one; the others were saved.
- **No failure email, ever:** check `~/.msmtp.log`: each email and whether Gmail accepted it. If Gmail did, look in Junk.

## Why it's set up this way

- **Snapshots, not nightly commits** (2026-12-08, Q98): the old nightly job committed half-finished work onto your branch, and the push job always said it had succeeded, so failed pushes went unnoticed for months.
- **Timers, not cron:** a night the laptop was off is caught up as soon as it's back on.
- **Email only on failure, a weekly report for the rest** (2026-12-05, Q22): no desktop pop-ups.
- **Déjà Dup on a timer** (2026-12-11, Q103): "it should run at the same time every night".
