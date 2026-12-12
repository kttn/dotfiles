---
description: How git and GitHub are set up on `MACHINE:main`: where the repos are, how git logs in to GitHub, what git ignores, and how repos are backed up.
applies-to: `MACHINE:main`
---

# Git and GitHub

Applies to: `MACHINE:main`. Names: `DOC:docs_conventions`([../docs_conventions.md](../docs_conventions.md)).

- Every repo is kept in `ENV:$GIT_CONTROLLED` or linked there (`DOC:git_repos`([git_repos.md](git_repos.md))).
- Git logs in to GitHub through `APP:gh`; no token is in any file or URL (`DOC:git_github`([git_github.md](git_github.md))).
- One ignore list for every repo on `MACHINE:main`, plus each repo's own (`DOC:git_ignore-lists`([git_ignore-lists.md](git_ignore-lists.md))).
- Every repo gets a nightly `TERM:BACKUP-GIT:snapshot`: `DOC:backups_git`([../backups/backups_git.md](../backups/backups_git.md)).

<!-- pages:start -->
| Page | About |
|---|---|
| `DOC:git_repos`([git_repos.md](git_repos.md)) | Where every git repo on `MACHINE:main` is: kept in `ENV:$GIT_CONTROLLED` or linked there, with each repo's GitHub remote. |
| `DOC:git_github`([git_github.md](git_github.md)) | How git logs in to GitHub on `MACHINE:main` (through `APP:gh`, with a fine-grained token kept by `APP:gh`), and what that token can and can't do. |
| `DOC:git_ignore-lists`([git_ignore-lists.md](git_ignore-lists.md)) | The files git never tracks on `MACHINE:main`: one ignore list for every repo, plus each repo's own `.gitignore`. |
<!-- pages:end -->
