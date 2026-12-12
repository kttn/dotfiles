---
description: How `APP:nvim` is installed and configured on `MACHINE:main`: the release build, the Lua config, the plugins, the language servers, and how to update each.
order: 1
applies-to: `MACHINE:main`
---

# Setup

Applies to: `MACHINE:main`.

## How it works

**`APP:nvim` is installed from Neovim's own release**, not the snap, by `SCRIPT:install_nvim(sh)`: each version in `FOLDER:~/.local/opt/nvim-v<version>`, the newest linked as `FILE:~/.local/bin/nvim`. Older versions stay until you delete them.

**The config**, `FOLDER:~/.config/nvim` (kept by `APP:chezmoi`), is Lua:

| File | Holds |
|---|---|
| `FILE:~/.config/nvim/init.lua` | settings, colours, auto-save and the other automatic actions, keys that don't belong to a plugin |
| `FILE:~/.config/nvim/lua/plugins.lua` | every plugin: what it's for, when it loads, its keys |
| `FILE:~/.config/nvim/lazy-lock.json` | the exact version of every plugin, so every machine gets the same |
| `FILE:~/.config/nvim/after/ftplugin/markdown.lua` | markdown files: fold by heading |
| `FILE:~/.config/nvim/plugin/secrets.lua` | secret files leave no copies (`DOC:nvim_saving`([nvim_saving.md](nvim_saving.md))) |
| `FILE:~/.config/nvim/README.md` | every plugin and every key |

**Plugins** are installed and loaded by `APP:lazy-nvim`: colour schemes (nightfox by default), `APP:telescope` and `APP:fzf` for finding files and text, `APP:harpoon` for jumping between a few marked files, `APP:which-key`, `APP:nvim-treesitter` (structure, colours, folds), `APP:render-markdown`, `APP:obsidian-nvim` (links and note search across `ENV:$SECOND_BRAIN`), `APP:gitsigns`, the language servers through `APP:mason`, and `APP:vim-obsession` (sessions for `APP:tmux`).

**Language servers** (what each does for you: completion, going to a definition, renaming, showing problems): bash (`bashls`), Python (`basedpyright`, `ruff`), Lua (`lua_ls`), Markdown (`marksman`). They start when you open a file of their kind.

**Keys:** the leader is Space. Press Space and wait: `APP:which-key` shows every key that can follow. `Space ?` lists every key with its description. The full table: `FILE:~/.config/nvim/README.md`.

## How to

**Update `APP:nvim`:** `install_nvim` (the latest release; `install_nvim <version>` for one version), then in `APP:nvim`: `:Lazy` (update plugins; commit the changed `FILE:lazy-lock.json`) and `:checkhealth`.

**Go back to the previous version:** `ln -sfn ~/.local/opt/nvim-v<old>/bin/nvim ~/.local/bin/nvim`.

**Add a plugin:** add it to `FILE:~/.config/nvim/lua/plugins.lua` with a `desc` on each of its keys, restart `APP:nvim`, add it to the README, commit `REPO:dotfiles`.

**Install or update a language server:** `:Mason`.

## Where things are

| What | Where |
|---|---|
| `APP:nvim` itself | `FOLDER:~/.local/opt/nvim-v<version>`, linked as `FILE:~/.local/bin/nvim` |
| The config | `FOLDER:~/.config/nvim` (in `REPO:dotfiles`) |
| The plugins | `FOLDER:~/.local/share/nvim/lazy` |
| `SCRIPT:install_nvim(sh)` | `FOLDER:$HOME_SCRIPTS/install/nvim` |

## When something goes wrong

- **An error at start-up after an update:** `:checkhealth`; `:Lazy` shows plugins that failed; going back to the previous `APP:nvim` version (above) is one command.

## Why it's set up this way

- **Neovim's release, not the snap** (2026-12-05): the snap added about 0.3 s to every start.
- **Every key has a description** (2026-12-05): `APP:which-key` and `Space ?` can then show what each key does.
