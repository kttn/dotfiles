---
description: Getting the agent sandbox (the AI container) working on a new machine, from backup: Docker, the sandbox folder, its keys, and claude-state.
order: 5
applies-to: `MACHINE:main`
---

# The agent sandbox on a new machine

Applies to: `MACHINE:main`.

## How it works

The agent sandbox is the Docker container the AI works in. `launch-claude`, `launch-deepseek` and `launch-agent-sandbox` (in `FILE:~/.config/shell-config/functions`) start it with `docker compose` from `FOLDER:$ARCHITECTURE_DOCKER_CONTAINER_DIR` (`~/git_controlled/my_notes/new_obsidian/agent-sandbox/`). It needs four things:

| Part | What it is | Where it comes from on a new machine |
|---|---|---|
| `FILE:Dockerfile`, `FILE:docker-compose.yml` | how the container is built and what it may see | `REPO:my_notes` (tracked there) |
| `FOLDER:Working` | the projects, mounted at `/workspace` | its own repo (`kttn/agent-sandbox`), cloned by `SCRIPT:install.sh(sh)`'s repos step |
| `FILE:.env.secrets` | two keys: `CLAUDE_CODE_OAUTH_TOKEN`, `DEEPSEEK_API_KEY` | `APP:keepassxc` (`DOC:secrets_where`([../secrets/secrets_where.md](../secrets/secrets_where.md))) |
| `FOLDER:claude-state` | the AI's side: the Claude login, every session's transcript (`conversation.md` and the run log are built from them), and the AI's memory notes | **a backup**: `APP:deja-dup`, a `APP:clonezilla` image, or `APP:idrive` |

## How to

1. **Docker:** `install.sh docker` (Docker's own repository and packages; adds you to the `docker` group). Log out and in once, so the group applies.
2. **The sandbox folder:** comes with `REPO:my_notes`; check `FILE:Dockerfile` and `FILE:docker-compose.yml` are in it.
3. **`FOLDER:Working`:** `install.sh repos` clones it and makes the link; it must sit at `agent-sandbox/Working`.
4. **The keys:** make `FILE:.env.secrets` in the sandbox folder (`install -m 600 /dev/null .env.secrets`), then put the two lines in with `APP:nvim`, the values from `APP:keepassxc`.
5. **`FOLDER:claude-state`, from backup:** restore the folder `agent-sandbox/claude-state` from `APP:deja-dup` (Restore, pick the folder), or copy it out of a `APP:clonezilla` image or `APP:idrive`. Don't start a fresh one: the transcripts and memory notes would be lost.
6. **Build and start:** `launch-agent-sandbox` (the first run builds the image, a few minutes), `exit`; then `launch-claude`.

## Where things are

| Thing | Place |
|---|---|
| the sandbox folder | `FOLDER:$ARCHITECTURE_DOCKER_CONTAINER_DIR` |
| the launch functions | `FILE:~/.config/shell-config/functions` (`REPO:dotfiles`) |
| the keys | `FILE:.env.secrets` in the sandbox folder (never in git: `REPO:my_notes` ignores it) |
| the AI's state | `FOLDER:claude-state` in the sandbox folder (ignored by `REPO:my_notes`; in every `APP:deja-dup` backup) |

## When something goes wrong

- **`permission denied` on the Docker socket:** you aren't in the `docker` group yet in this login; log out and in.
- **Claude asks to log in:** `FOLDER:claude-state` is missing or empty, or `FILE:.env.secrets` lacks `CLAUDE_CODE_OAUTH_TOKEN`.
- **The build fails:** usually the network; run `launch-agent-sandbox` again.
- **Ctrl+Z pressed by accident inside `launch-claude`:** Claude pauses inside the container and the container's shell moves on, so `fg` finds nothing. In that shell run `claude --continue`: it reopens the latest conversation (2026-12-14; Ctrl+Z left as it is, Nick's choice).

## Why it's set up this way

- **`claude-state` from backup, never fresh** (Nick, 2026-12-14, Q132 3: "FROM BACKUP"): it holds the transcripts the records are built from, and the AI's memory of how Nick works.
- **`docker compose`, not the old `docker-compose`** (Q132 1, 2026-12-14): the old one is no longer maintained; Docker's own packages come from Docker's repository.
