---
description: Getting the agent sandbox (the AI container) working on a new machine, from backup: Docker, the sandbox folder, its keys, and claude-state.
order: 5
applies-to: `MACHINE:main`
---

# The agent sandbox on a new machine

Applies to: `MACHINE:main`.

## How it works

The agent sandbox (`CONTAINER:orchestrator`) is the Docker container the AI works in. `launch-claude`, `launch-deepseek`, `launch-gemini` and `launch-agent-sandbox` (in `FILE:~/.config/shell-config/functions`) start it with `sudo docker compose -f /etc/agent-sandbox/orchestrator/docker-compose.yml run --rm agent`: one fingerprint touch each time. The container sees only `FOLDER:Working` and `FOLDER:claude-state`; it runs with no capabilities and no new privileges, limited to 2 CPUs and 4 GB, and is removed when you leave it (`--rm`). It needs four things:

| Part | What it is | Where it comes from on a new machine |
|---|---|---|
| `FILE:Dockerfile`, `FILE:docker-compose.yml` | how the container is built and what it may see; root-owned in `FOLDER:/etc/agent-sandbox/orchestrator` | a `APP:clonezilla` image or `APP:timeshift` snapshot of `MACHINE:main`; older copies (`*.moved-to-etc-1784`) are in `REPO:my_notes`, in the sandbox folder |
| `FOLDER:Working` | the projects, mounted at `/workspace` | its own repo (`kttn/agent-sandbox`), cloned by `SCRIPT:install.sh(sh)`'s repos step |
| `FILE:$SECRETS_DIR/secrets_agent-sandbox.env` | two keys: `CLAUDE_CODE_OAUTH_TOKEN`, `DEEPSEEK_API_KEY`; `FILE:docker-compose.yml` hands the file to the `agent` service as env vars (`env_file:`) | `APP:keepassxc` (`DOC:secrets_where`([../secrets/secrets_where.md](../secrets/secrets_where.md))) |
| the `gemini` service | the same image for Google's Antigravity CLI (`APP:agy`), started by `launch-gemini` with `--dangerously-skip-permissions` (it approves every action itself). It gets `FOLDER:Working` and its own sign-in folder `FOLDER:$SECRETS_DIR/gemini-state` (mounted as the container's `~/.gemini`), but not `FILE:$SECRETS_DIR/secrets_agent-sandbox.env`, so it never sees the Claude or DeepSeek keys | sign in once inside it: `agy login --no-browser`, open the link, paste the code back |
| `FOLDER:claude-state` | the AI's side: the Claude login, every session's transcript (`conversation.md` and the run log are built from them), and the AI's memory notes | **a backup**: `APP:deja-dup`, a `APP:clonezilla` image, or `APP:idrive` |

## How to

1. **Docker:** `install.sh docker` (Docker's own repository and packages). It doesn't add you to the `docker` group: being in it is root without a password. If `id` lists `docker` anyway, take yourself out: `sudo gpasswd -d $USER docker`, then log out and in.
2. **The setup files:** put `FILE:Dockerfile` and `FILE:docker-compose.yml` in `FOLDER:/etc/agent-sandbox/orchestrator`, owned by root (`sudo install -d /etc/agent-sandbox/orchestrator`, then `sudo cp` them there from the image or snapshot). The sandbox folder itself comes with `REPO:my_notes`.
3. **`FOLDER:Working`:** `install.sh repos` clones it and makes the link; it must sit at `agent-sandbox/Working`.
4. **The keys:** make the file `install -m 600 /dev/null $SECRETS_DIR/secrets_agent-sandbox.env`, then put the two lines (`CLAUDE_CODE_OAUTH_TOKEN=<value>`, `DEEPSEEK_API_KEY=<value>`) in with `APP:nvim`, the values from `APP:keepassxc`.
5. **`FOLDER:claude-state`, from backup:** restore the folder `agent-sandbox/claude-state` from `APP:deja-dup` (Restore, pick the folder), or copy it out of a `APP:clonezilla` image or `APP:idrive`. Don't start a fresh one: the transcripts and memory notes would be lost.
6. **Build and start:** `launch-agent-sandbox` (touch the reader; the first run builds the image, a few minutes), `exit`; then `launch-claude`.

**Change the container's setup** (what it may see, what the image holds): `sudoedit /etc/agent-sandbox/orchestrator/docker-compose.yml` (or `Dockerfile`), then rebuild: `sudo docker compose -f /etc/agent-sandbox/orchestrator/docker-compose.yml build agent`.

**Update `APP:claude-code`, `APP:agy` and the base system in the image:** `sudo docker compose -f /etc/agent-sandbox/orchestrator/docker-compose.yml build --no-cache --pull agent` (a few minutes; `--no-cache` redoes every step of `FILE:Dockerfile`, so the installers fetch the newest versions; `--pull` fetches the newest base image). Containers already open keep the old image until those containers close; the next `launch-claude` or `launch-gemini` starts from the new image. Then `sudo docker image prune -f` deletes the old image's layers once no container uses those layers. Do this now and then (for example when a new Claude model needs a newer `APP:claude-code`): `APP:claude-code` updates itself inside a container, but the update is lost when the container is removed, so each launch starts at the version built into the image. **Pick a model in `APP:claude-code`:** `/model`, or `/model <model id>` (for example `/model claude-opus-5-6`), which also saves the model as the default for new sessions (kept in `FOLDER:claude-state`). **See or stop containers:** `sudo docker ps`, `sudo docker stop <name>`. Each container is removed when its session ends (`--rm`); one still listed belongs to a session that's still open somewhere (a terminal, a tmux window). Stopped leftovers: `sudo docker ps -a` lists them, `sudo docker container prune` clears them; the health report flags more than 3.

## Where things are

| Thing | Place |
|---|---|
| the container's setup (root-owned) | `FILE:/etc/agent-sandbox/orchestrator/docker-compose.yml`, `FILE:/etc/agent-sandbox/orchestrator/Dockerfile` (the image adds poppler-utils and pypdf, for reading PDFs) |
| the sandbox folder | `FOLDER:$ARCHITECTURE_DOCKER_CONTAINER_DIR` |
| container counts for the health report (you aren't in the `docker` group) | `FILE:/var/lib/docker-status/status`, written hourly by the root job `FILE:/etc/cron.hourly/docker-status` |
| the launch functions | `FILE:~/.config/shell-config/functions` (`REPO:dotfiles`) |
| the keys | `FILE:$SECRETS_DIR/secrets_agent-sandbox.env` (in `FOLDER:$SECRETS_DIR`, outside every repo) |
| the AI's state | `FOLDER:claude-state` in the sandbox folder (ignored by `REPO:my_notes`; in every `APP:deja-dup` backup) |
| `APP:agy`'s sign-in | `FOLDER:$SECRETS_DIR/gemini-state` (mounted as the container's `~/.gemini`) |

## When something goes wrong

- **`permission denied` on the Docker socket:** a `docker` command without `sudo`; you aren't in the `docker` group on purpose. Use `sudo docker ...`.
- **Files made inside the container are lost:** only `FOLDER:/workspace` (`FOLDER:Working`) and the AI's state survive; everything else, the container's `/tmp` included, goes when the container is removed.
- **Claude asks to log in:** `FOLDER:claude-state` is missing or empty, or `FILE:$SECRETS_DIR/secrets_agent-sandbox.env` lacks `CLAUDE_CODE_OAUTH_TOKEN`.
- **The build fails:** usually the network; run `launch-agent-sandbox` (or the build command) again. A failed build leaves the old image in place.
- **`launch-gemini` or the build refuses because a container is running:** close the other session first (`/exit`, then `exit`); `sudo docker ps` shows what's still open.
- **Ctrl+Z pressed by accident inside `launch-claude`:** Claude pauses inside the container and the container's shell moves on, so `fg` finds nothing. In that shell run `claude --continue`: it reopens the latest conversation (2026-12-14; Ctrl+Z left as it is, Nick's choice).

## Why it's set up this way

- **No `docker` group; setup files root-owned** (2026-12-16): being in the `docker` group is root without sudo: a step could start a container with the whole disk mounted, and no sudo line would show. With the setup files root-owned, no step run as you can change what the container may see. See `DOC:ai_overview`([../ai/ai_overview.md](../ai/ai_overview.md)).

- **`claude-state` from backup, never fresh** (Nick, 2026-12-14, Q132 3: "FROM BACKUP"): it holds the transcripts the records are built from, and the AI's memory of how Nick works.
- **`docker compose`, not the old `docker-compose`** (Q132 1, 2026-12-14): the old one is no longer maintained; Docker's own packages come from Docker's repository.
- **The keys and `APP:agy`'s sign-in in `FOLDER:$SECRETS_DIR`** (2026-12-21, `PRINCIPLE:every-secret-in-secrets-dir`([../docs_principles.md](../docs_principles.md#every-secret-in-secrets-dir))): before, the keys sat in the sandbox folder inside `REPO:my_notes`, and Syncthing had copied that folder to `MACHINE:backup-server` before the folder was skipped.
