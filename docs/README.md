---
description: The index of the docs.
applies-to: every `MACHINE:`
---

# Docs: how the setup works

How the setup is, why, and how to do things with it, so it can be understood and rebuilt later. The docs live in `REPO:dotfiles`, `FOLDER:docs` (`APP:chezmoi` doesn't copy them into home); `KEY:Super+c` lists them.

**Start with `DOC:conventions`([conventions.md](conventions.md)):** how every name is written (`APP:deja-dup`, `SCRIPT:backup_git(py)`, …), the machines, the env vars, and the shape of every page.

The table is built by `SCRIPT:docs_index(py)`.

<!-- pages:start -->
| Doc | About |
|---|---|
| `DOC:conventions`([conventions.md](conventions.md)) | How the docs are written: the kinds of names, suffixes, machines, env vars, terms, and the shape of every page. |
| `DOC:principles`([principles.md](principles.md)) | The rules the setup follows, each with a name that other docs cite. |
| `DOC:backups`([backups/](backups/README.md)) | What's backed up, where to, how often, how you hear of a failure, how to get things back. (11 pages) |
| `DOC:sway`([sway/](sway/README.md)) | The desktop (sway) on `MACHINE:main`, and what's different from GNOME. (1 page) |
<!-- pages:end -->

To come: `DOC:jobs-and-email`, `DOC:git`, `DOC:updates`, `DOC:login`, `DOC:install`, and the rest of `DOC:sway`.
