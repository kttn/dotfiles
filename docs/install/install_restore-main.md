---
description: Putting `MACHINE:main` back after its disk dies or is replaced: the fast way (a Clonezilla image) and the clean way (a new install plus your data from the backups).
order: 4
applies-to: `MACHINE:main`
---

# Restoring MACHINE:main

Applies to: `MACHINE:main`.

## How to

**The fast way: the newest `APP:clonezilla` image.** Boot the `APP:clonezilla` stick, restore the newest checked image (Monday's or Thursday's SSD) onto the new disk. Then bring it up to date: the git repos (`git pull` in each, or the snapshots), and anything newer than the image from `APP:deja-dup` (`DOC:backups_clonezilla`([../backups/backups_clonezilla.md](../backups/backups_clonezilla.md))).

**The clean way: a new install plus your data.**
1. Set up the machine as new, with the `full` profile (`DOC:install_new-machine`([install_new-machine.md](install_new-machine.md))). That brings back every config, package, tool, repo and service.
2. Restore your home folder's data from `APP:deja-dup` (Restore, pick the newest date; choose the folders, e.g. `FOLDER:~/Documents`, `FOLDER:$BACKUPS`, `FOLDER:$ARCHIVE`) (`DOC:backups_deja-dup`([../backups/backups_deja-dup.md](../backups/backups_deja-dup.md))).
   - **Where the backups are:** `APP:deja-dup`'s storage location is a network server, `sftp://nserv@10.0.0.3/media/nserv/n-t490/`, folder `deja-dup-home-new-3` (`MACHINE:backup-server`, the t430). On the new machine choose Restore, then that location and folder.
   - **How it logs in:** with your SSH key, no password (`FILE:~/.ssh/id_rsa`, restored from `APP:keepassxc` in step 5 of the new-machine steps). Without the key, the t430's own password for `nserv` works too.
   - **Restore `FOLDER:claude-state` too** (in `FOLDER:$ARCHITECTURE_DOCKER_CONTAINER_DIR`): the AI's login, transcripts and memory notes (`DOC:install_agent-sandbox`([install_agent-sandbox.md](install_agent-sandbox.md))).
3. Work not yet committed in a repo: take it from the repo's `BRANCH:backup/nightly` (`DOC:backups_git`([../backups/backups_git.md](../backups/backups_git.md))).
4. Check with `report_health`.

## Why it's set up this way

- **Two ways:** the image is fastest and exact but up to a few days old; the clean way takes longer but leaves out anything that had gone wrong on the old disk.
