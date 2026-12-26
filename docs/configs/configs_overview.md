---
description: How the config files on `MACHINE:main` are kept: `APP:chezmoi`, with every config in `REPO:dotfiles`.
applies-to: `MACHINE:main`
---

# Config files

Applies to: `MACHINE:main`. Names: `DOC:docs_conventions`([../docs_conventions.md](../docs_conventions.md)).

Every config file worth keeping is in `REPO:dotfiles`, kept by `APP:chezmoi`, so a new machine gets them all with `chezmoi init` (`DOC:configs_chezmoi`([configs_chezmoi.md](configs_chezmoi.md))).

<!-- pages:start -->
| Page | About |
|---|---|
| `DOC:configs_chezmoi`([configs_chezmoi.md](configs_chezmoi.md)) | How `APP:chezmoi` keeps the config files on `MACHINE:main`: links into `REPO:dotfiles`, which files are copies instead, and how to add, edit and commit. |
| `DOC:configs_files`([configs_files.md](configs_files.md)) | Every config file `APP:chezmoi` keeps for `MACHINE:main`, the program that reads each one, what is set in it, and the page that explains it. |
<!-- pages:end -->
