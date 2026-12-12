# Neovim setup

Nick's nvim config (`~/.config/nvim/`), rewritten 2026-12-05 from `init.vim` to Lua with lazy.nvim. Nvim 0.13 (from Neovim's release, installed by install_nvim; not the snap).

| File | What |
|---|---|
| `init.lua` | settings, colours, auto-save and other automatic actions, the keys that don't belong to a plugin |
| `lua/plugins.lua` | every plugin: what it's for, when it loads, its keys |
| `lazy-lock.json` | the exact version of every plugin (made by lazy.nvim; commit it so every machine gets the same) |
| `README.md` | this file |

**In the moment:** press `Space` and wait: which-key shows every key that can follow. `Space ?` lists every mapping with its description (searchable).

## Plugins

| Plugin | For | Loads |
|---|---|---|
| lazy.nvim | installs, updates and loads the plugins; `:Lazy` | always |
| nightfox, tokyonight, gruvbox, everforest, vim-dim | colour schemes; nightfox is the default, the others are options (`Space f c`, remembered) | at start |
| telescope (+ plenary) | fuzzy finding inside nvim | on its keys |
| fzf.vim (+ fzf) | the shell's fzf inside nvim | on its keys |
| harpoon (harpoon2) | mark a few files, jump to them by number | on its keys |
| which-key | shows what keys do as you type them | just after start |
| nvim-treesitter | understands code and markdown structure (colours, folds); parsers: bash, python, lua, markdown, json, yaml, html, scheme, vim | at start |
| render-markdown | draws headings, tables, lists, code blocks in markdown files | markdown files |
| obsidian.nvim | `[[links]]`, backlinks and note search across `$SECOND_BRAIN`; never adds headers to notes | markdown files |
| goyo | distraction-free writing, `:Goyo` | on `:Goyo` |
| gitsigns | marks changed lines in git repos | on opening a file |
| mason, mason-lspconfig, nvim-lspconfig | install and run language servers: bash (`bashls`, needs npm), Python (`basedpyright`, `ruff`), Lua (`lua_ls`), Markdown (`marksman`); `:Mason` | on opening a file |
| vim-obsession | keeps `Session.vim` up to date for tmux-resurrect | on `Space s s` |
| zk-nvim, orgmode, chezmoi.nvim | kept as options, turned off (`enabled = false` in `plugins.lua`) | never |

Completion comes from nvim itself (0.11+) once a language server is running: suggestions pop up as you type; `Ctrl+y` accepts, `Ctrl+n`/`Ctrl+p` move.

## Keys (leader = Space)

| Keys | Does |
|---|---|
| `Space ?` | list every key mapping |
| `Space f f` / `f g` | find a file / text in files, below the current folder (telescope) |
| `Space f b` / `f o` | find an open file / a recent file |
| `Space f n` / `f N` | find a note / text in notes (`$SECOND_BRAIN`) |
| `Space f h` / `f k` / `f c` | nvim help / key mappings / colour scheme (with preview; remembered) |
| `Space z f` / `z g` / `z b` / `z h` / `z l` | the same with fzf: file, text, open file, recent file, line |
| `Space h a` / `h h` | harpoon: add this file / the menu |
| `Space 1`…`5`, `Space h n` / `h p` | harpoon: file 1–5, next, previous |
| `Space o b` / `o l` / `o s` / `o q` | notes: backlinks, links here, search, open by name |
| `] h` / `[ h` | next / previous git change |
| `Space g p` / `g b` / `g r` | git: show this change / who changed this line / undo this change |
| `gd`, `K`, `grn`, `gra`, `grr` | language server: definition, hover, rename, actions, references |
| `Space l f` / `l d` / `l l` | format the file / show this problem / list the file's problems |
| `"+y`, `"+p` | yank to / paste from the system clipboard (nvim's own way; plain `y`/`p` stay inside nvim) |
| `Space s s` | start or stop saving the session (`:Obsess`) |
| `Space e v` / `e p` / `s v` | edit `init.lua` / edit `plugins.lua` / reload |
| `Esc` | clear search highlighting |
| `Space u o` | put the file back as it was when opened (auto-save has already written your changes; this undoes them and writes again) |
| `Space a t` | auto-save off / on for this file; while off, `:q!` leaves without saving, as usual |

## Folding and outline (markdown)

Markdown files fold by heading: each heading folds its section. Files open unfolded. (`after/ftplugin/markdown.lua`; other files still fold by `{{{ }}}` markers.)

| Keys | Does |
|---|---|
| `za` | fold / unfold the section the cursor is in |
| `zc` / `zo` | close / open that section's fold |
| `zM` / `zR` | fold everything / unfold everything |
| `zm` / `zr` | fold one heading level more / less (e.g. `zM` then `zr` shows only the top headings) |
| `zj` / `zk` | jump to the next / previous fold |
| `gO` | outline: every heading in a side window; Enter jumps there, `:q` closes it |
| `Space m f` | this file: switch between heading folds and `{{{ }}}` marker folds |

## Settings worth knowing

- **Auto-save:** files are written when you leave insert mode, change text in normal mode, or switch away from nvim. To leave without keeping changes: `Space u o` (back to how it was when opened), or `Space a t` first (auto-save off for that file).
- **Swap files:** kept, so a file open in another nvim opens read-only here, with a message. Stale ones (their nvim gone, nothing unsaved) are deleted without asking; only a crash mid-edit still asks, so the changes can be recovered (Q97a).
- **Undo survives closing:** undo history is kept in `~/.local/state/nvim/undo/`.
- **Files changed elsewhere** are reloaded when nvim gets focus (needs tmux's `focus-events on`).
- **Colours:** transparent background; markdown headings red → orange → yellow → green → cyan → magenta; italics gold; `==text==` black on yellow; `{{{`/`}}}` green; lines starting `!!!` yellow.
- **Folding** by `{{{` and `}}}` markers; markdown by heading (keys above). Relative line numbers, cursor line and column. Search ignores case until you type a capital.
- Unused language providers (Python, Node, Perl, Ruby) are off, which speeds start-up.

## On a new machine

chezmoi puts this folder in place; the first start of nvim installs lazy.nvim, then every plugin at the versions in `lazy-lock.json`; mason then installs the language servers. Needs: git, `rg`, `wl-clipboard`, a C compiler and the `tree-sitter` CLI (for parsers), npm (for `bashls`).

## Updating

`:Lazy update` updates the plugins and rewrites `lazy-lock.json` (commit it). `:Mason` → `U` updates the language servers. `:checkhealth` checks everything.
