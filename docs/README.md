# Docs: how this laptop is set up

How the t490 is set up, why, and how to do things with it, so it can be understood and rebuilt later. One doc per area. They live in REPO:dotfiles, FOLDER:docs (chezmoi doesn't copy them into home); KEY:Super+c lists them.

**Each doc has the same parts:** At a glance, How it works, How to, Where things are, When something goes wrong, Why it's set up this way. Each fact has one home; other docs link to it (DOC:name).

**Names say what they are** (colonation): SCRIPT:backup_git(py) (a script, and its language: py, sh), TIMER:, SERVICE:, ALIAS:`back`, FUNCTION:, KEY:Super+c, ENV:$BACKUPS, FILE:, FOLDER:, APP:, PACKAGE:, REPO:, BRANCH:, DOC:.

| Doc | About |
|---|---|
| DOC:backups ([backups.md](backups.md)) | what's backed up, where, how often, how to get things back |
| DOC:sway ([sway.md](sway.md)) | the desktop; so far: apps that need root (the password window, SCRIPT:timeshift-open(sh)) |

To come: DOC:jobs-and-email, DOC:git, DOC:updates, DOC:login, and the rest of DOC:sway.
