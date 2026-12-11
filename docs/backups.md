# Backups

What on this laptop (the t490) is backed up, where to, how often, how you hear when one fails, and how to get things back.

Names say what kind of thing they are (SCRIPT:, TIMER:, ALIAS:, KEY:, …); see DOC:README.

## At a glance

| What | Kept by | Where to | When | If it fails |
|---|---|---|---|---|
| All of home (`~`) | APP:Déjà Dup, run by SCRIPT:backup_deja-dup(sh) | the server on the t430 (`nserv@10.0.0.3`, over sftp) | nightly 03:30 | email; SCRIPT:report_health(py) |
| The system (everything but home) | APP:Timeshift | the laptop's own disk, FOLDER:/timeshift | at boot, daily, weekly, monthly | SCRIPT:report_health(py) (newest snapshot's age) |
| Every git repo in FOLDER:~/git_controlled | SCRIPT:backup_git(py) | GitHub, BRANCH:backup/nightly | nightly 02:00 | email; SCRIPT:report_health(py) |
| The whole disk, bootable | APP:Clonezilla, by hand | two external SSDs, one per night | Monday and Thursday overnight | FILE:~/backups/user-maintained-clonezilla-backups-log.txt |
| Firefox bookmarks and settings | SCRIPT:backup_firefox(py) | FOLDER:~/backups/firefox | nightly 00:30 | email |
| Spotify playlists | SCRIPT:backup_spotify(py) | FOLDER:~/backups/spotify | nightly 00:00 | email |
| What's installed | SCRIPT:backup_package-lists(sh) | FOLDER:~/backups/package-lists | nightly 01:00 | email |
| FOLDER:/etc, encrypted | SCRIPT:backup_etc(sh), by hand | FOLDER:~/backups/etc | when you run it | — |
| Notes and the KeePass file | SCRIPT:backup_notes-usb(sh), by hand | a USB stick you pick | when you run it | — |
| (not checked yet) | APP:IDrive | IDrive's cloud | continuous | — |

FOLDER:~/backups and FOLDER:~/archive are inside home, so APP:Déjà Dup carries them to the server too.

**How you hear about a failure:** every nightly job runs through SCRIPT:run-job(sh), which logs it and **emails you only when it fails**. SCRIPT:report_health(py), emailed Sundays 10:00, lists each backup's age and any job that failed. The emails go out through PACKAGE:msmtp from your Gmail account; if none arrive, see DOC:jobs-and-email (to come).

## How it works

### Home: Déjà Dup

APP:Déjà Dup backs up all of home, minus caches, to the server on the t430. Each night saves only what changed since the last backup (incremental). The backups are not encrypted (TODO: encrypt).

APP:Déjà Dup's own "automatic backup" setting is **off**. TIMER:backup_deja-dup starts SCRIPT:backup_deja-dup(sh) at 03:30, which:
1. checks that you're logged in (APP:Déjà Dup needs your session; a locked or dark screen is fine);
2. starts APP:Déjà Dup's normal backup and waits for it to end (at most 6 hours);
3. fails, so you get an email, if APP:Déjà Dup didn't record a new backup.

If you aren't logged in at 03:30, the run fails and says so; run SCRIPT:backup_deja-dup(sh) yourself once you're back (TODO: do this by itself at login).

What to back up, where to, and restoring are set in APP:Déjà Dup's own window.

### The system: Timeshift

APP:Timeshift takes snapshots of the system, not home (FOLDER:/home/nick and FOLDER:/home/rob are excluded). They're for undoing a bad update or a broken setting; they're on the same disk, so they don't help if the disk dies (APP:Clonezilla does).

| Snapshot | When | How many it keeps |
|---|---|---|
| boot | 10 minutes after each start-up | 3 |
| daily | once a day | 3 |
| weekly | once a week | 1 |
| monthly | once a month | 1 |
| hourly | off | — |

Every hour, root's cron runs `timeshift --check`, which takes a snapshot only when one is due; FILE:/etc/cron.d/timeshift-boot takes the boot one. Older snapshots beyond the counts are deleted by APP:Timeshift itself.

**Opening it:** KEY:Super+Shift+t, or KEY:Super+d and "Timeshift", or KEY:Super+c's launch section. All three run SCRIPT:timeshift-open(sh), which asks for your password first. Why it needs its own launcher under sway: DOC:sway, "Apps that need root".

### Git repos: backup_git

SCRIPT:backup_git(py) saves every repo in FOLDER:~/git_controlled each night at 02:00 as a **snapshot**: a commit of everything in it as it is, half-finished work included, on BRANCH:backup/nightly, which it then pushes to GitHub.

- **Your own branch is never touched.** The snapshot is made with a separate index, so your branch, its history and `git status` stay as you left them. Your branch on GitHub moves only when you commit; if it's ahead of GitHub, SCRIPT:backup_git(py) pushes it too.
- If nothing changed since the last snapshot, there's no new one.
- A changed file over 10 MB, or one that looks like it holds a token or a private key, stops that repo's snapshot and names the file. The other repos carry on.
- It refuses a repo that is mid-merge or on no branch (detached HEAD), and a broken link, and says so.
- Which repos and what's left out: FILE:scripts/backups/git/repos.conf. A repo is included by linking it into FOLDER:~/git_controlled; making a new repo on GitHub: DOC:git (to come).

Every repo gets snapshots (FILE:principles.md, "Backups").

### The whole disk: Clonezilla

Bootable APP:Clonezilla images of the whole laptop, made by hand from the Clonezilla USB stick: **Monday and Thursday overnight, one external SSD each night**, so there are always two images on two drives. Each image is checked by booting it the next day, and each image and its check get a line in FILE:~/backups/user-maintained-clonezilla-backups-log.txt (ALIAS:`back` opens it). The Clonezilla stick's own files are kept in FOLDER:~/backups/clonezilla-usb-images.

### Smaller ones

- **Firefox** (SCRIPT:backup_firefox(py)): for each profile, its bookmark backups, settings and extension list into FOLDER:~/backups/firefox/DATE, and the newest bookmarks-and-history file into `latest/`. No passwords (Firefox Sync and APP:KeePassXC hold those). Dated folders older than 60 days are removed.
- **Spotify** (SCRIPT:backup_spotify(py)): Liked Songs and every playlist, in order, with Spotify's IDs, one dated folder per run.
- **Package lists** (SCRIPT:backup_package-lists(sh)): what's installed, for rebuilding the machine: apt (what you installed, and everything), snaps, flatpaks, pip and pipx packages, the crontab and the timers. One dated folder per run, and a copy in `latest/`.
- **FOLDER:/etc** (SCRIPT:backup_etc(sh)): an encrypted copy (tar, then gpg with a passphrase), by hand. FOLDER:/etc is also kept in git on the laptop by PACKAGE:etckeeper, which commits after every apt run and once a day.
- **Notes to USB** (SCRIPT:backup_notes-usb(sh)): copies the notes (ENV:$SECOND_BRAIN) and the KeePass file to a USB stick you pick, then unmounts it.

### Where backups made on the laptop go

FOLDER:~/backups (ENV:$BACKUPS) has one folder per source (`firefox/`, `spotify/`, `package-lists/`, `etc/`, …). A script that saves something makes its own folder there and, if it runs nightly, a dated folder per run.

### The archive

FOLDER:~/archive holds things that are no longer used but kept for reference.
- Each is one file, `STAMP_name.tar.gz` (a git history as `STAMP_name.bundle`), the stamp being when it was archived.
- Before the original is deleted, the archive is checked against it: its file count (or, for a bundle, `git bundle verify`).
- Nothing in it is used by anything; it's carried to the server by APP:Déjà Dup with the rest of home.

## How to

**Get a file back from home:** open APP:Déjà Dup (KEY:Super+d, "Backups") → Restore, pick the date, then the files.

**Get a file back from a repo's snapshot:** in that repo,
```
git checkout backup/nightly -- path/to/file
```
That puts last night's version in place; your branch isn't changed until you commit it. To look first: `git show backup/nightly:path/to/file`, or BRANCH:backup/nightly on GitHub. `git log backup/nightly` lists the nights.

**Undo a bad system update:** KEY:Super+Shift+t → pick a snapshot from before the update → Restore.

**Run a backup now:** run the script (`backup_deja-dup`, `backup_git`, or `backup_git my_notes` for one repo, …), or KEY:Super+t, pick the job, Ctrl+R.

**See whether last night's backups ran:** KEY:Super+t (each job's last run and result), or `report_health`.

**Make a Clonezilla image:** boot the Clonezilla stick, make the image on that night's SSD, boot the image the next day to check it, and add a line to the log (ALIAS:`back`). (The step-by-step: TODO.)

**Archive something:** `tar -czf ~/archive/$(date +%Y%m%d%H%M%S)_NAME.tar.gz -C PARENT NAME`, compare the file counts (`tar -tzf … | wc -l` against `find PARENT/NAME | wc -l`), then delete the original.

## Where things are

| What | Where |
|---|---|
| Job logs | `~/.local/state/logs/NAME.log`, and `NAME.last` (the last run's time and exit code) |
| The timers | FOLDER:scripts/jobs/timers (KEY:Super+t lists them) |
| SCRIPT:backup_git(py)'s settings | FILE:scripts/backups/git/repos.conf |
| APP:Déjà Dup's settings | its window, or `gsettings list-recursively org.gnome.DejaDup` |
| APP:Déjà Dup's record of past backups | FOLDER:~/.cache/deja-dup |
| APP:Timeshift's settings and logs | FILE:/etc/timeshift/timeshift.json, FOLDER:/var/log/timeshift |
| APP:Timeshift's snapshots | FOLDER:/timeshift/snapshots |
| Backups made on the laptop | FOLDER:~/backups (ENV:$BACKUPS) |
| Archived things | FOLDER:~/archive |

## When something goes wrong

- **A failure email:** it names the job and ends with its last output; the full log is `~/.local/state/logs/NAME.log`.
- **SCRIPT:backup_deja-dup(sh), "no logged-in session":** you were logged out at 03:30. Run `backup_deja-dup` once you're back.
- **SCRIPT:backup_deja-dup(sh), "ended without recording a new backup":** most likely the server was off or unreachable. APP:Déjà Dup's own messages: `journalctl --user -t deja-dup`; or open it and "Back Up Now" to see the error.
- **SCRIPT:backup_git(py) failed for one repo:** the email names the repo and why (a big file, a token-like file, mid-merge, a refused push). Fix that one; the others were saved.
- **SCRIPT:report_health(py) says Timeshift's newest snapshot is old:** open APP:Timeshift (KEY:Super+Shift+t); check its log in FOLDER:/var/log/timeshift and that the disk isn't full.

## Why it's set up this way

- **Snapshots on their own branch, not nightly commits** (2026-12-08): commits made by a job mixed half-finished work into your history, and the old push job reported success when pushes failed.
- **Timers, not cron:** a night the laptop was off is caught up as soon as it's back on, and every run is logged.
- **Email only on failure, a weekly report for the rest** (2026-12-05): no desktop pop-ups.
- **APP:Déjà Dup on a timer** (2026-12-11): it runs at the same time every night, and a failed night sends an email (its own schedule drifted and failed silently).
- **APP:Clonezilla on two SSDs, alternating:** if one drive or one image is bad, the other is at most a few days older.
