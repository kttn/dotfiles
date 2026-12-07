-- init.lua: Nick's Neovim setup (replaces init.vim, 2026-12-05). What everything is: README.md in this folder.
-- Plugins are in lua/plugins.lua (managed by lazy.nvim; exact versions pinned in lazy-lock.json).
-- Every key mapping has a description, so `Space ?` lists them all and which-key shows them as you type.

-- Leader first: plugins read it when they load.
vim.g.mapleader = " "
vim.g.maplocalleader = " "

-- Language "providers" (Python, Node, Perl, Ruby plugins) aren't used; turning them off speeds up start-up.
vim.g.loaded_python3_provider = 0
vim.g.loaded_node_provider = 0
vim.g.loaded_perl_provider = 0
vim.g.loaded_ruby_provider = 0

----------------------------------------------------------------------------------------------------
-- Options
----------------------------------------------------------------------------------------------------
local o = vim.opt
o.history = 10000          -- command-line history (nvim's default; init.vim had lowered it to 1000)
o.termguicolors = true     -- full colours (tmux needs the RGB setting too: README.md)

o.number = true
o.relativenumber = true
o.cursorline = true
o.cursorcolumn = true
o.showmatch = true
o.conceallevel = 2         -- hide markdown markup where render-markdown draws it
o.splitright = true        -- :vs opens to the right
o.splitbelow = true
o.signcolumn = "yes"       -- room in the margin for git and error marks, so text doesn't jump

o.shiftwidth = 4
o.tabstop = 4

o.ignorecase = true
o.smartcase = true         -- case matters once you type a capital

o.wildmode = "list:longest"
o.wildignore = "*.docx,*.jpg,*.png,*.gif,*.pdf,*.pyc,*.exe,*.flv,*.img,*.xlsx"

o.foldmethod = "marker"    -- folds marked with {{{ and }}}

o.undofile = true          -- undo history survives closing the file (kept in ~/.local/state/nvim/undo)
o.autoread = true          -- reload files changed outside nvim (checked when nvim gets focus)
o.updatetime = 300
o.completeopt = { "menuone", "noselect", "popup" }

----------------------------------------------------------------------------------------------------
-- Plugins (lazy.nvim installs itself the first time)
----------------------------------------------------------------------------------------------------
local lazypath = vim.fn.stdpath("data") .. "/lazy/lazy.nvim"
if not vim.uv.fs_stat(lazypath) then
  vim.fn.system({ "git", "clone", "--filter=blob:none", "--branch=stable",
    "https://github.com/folke/lazy.nvim.git", lazypath })
end
vim.opt.rtp:prepend(lazypath)
require("lazy").setup("plugins", {
  install = { colorscheme = { "nightfox" } },
  change_detection = { notify = false },
  rocks = { enabled = false },  -- no plugin here needs luarocks (Lua packages); stops a :checkhealth error
  performance = { rtp = { disabled_plugins = { "gzip", "tarPlugin", "tohtml", "tutor", "zipPlugin", "netrwPlugin" } } },
})

----------------------------------------------------------------------------------------------------
-- Colour scheme: the last one chosen is remembered (pick with Space f c)
----------------------------------------------------------------------------------------------------
local scheme_file = vim.fn.stdpath("state") .. "/colorscheme"
local function apply_extras()
  -- transparent background (the terminal's shows through)
  vim.api.nvim_set_hl(0, "Normal", { bg = "NONE" })
  vim.api.nvim_set_hl(0, "NonText", { bg = "NONE" })
  -- markdown: italics gold; ==highlighted text== black on yellow; headings red to magenta
  vim.api.nvim_set_hl(0, "markdownItalic", { fg = "#FFD700", italic = true })
  vim.api.nvim_set_hl(0, "MarkdownHighlightText", { fg = "#000000", bg = "#FFD700", bold = true })
  local heads = { "#ff0000", "#ff9900", "#ffff00", "#00ff00", "#00ffff", "#ff00ff" }
  for i, c in ipairs(heads) do
    vim.api.nvim_set_hl(0, "@markup.heading." .. i .. ".markdown", { fg = c })
  end
  -- {{{ and }}} bright green; lines starting !!! bright yellow
  vim.api.nvim_set_hl(0, "TripleBrace", { fg = "#00ff00", bold = true })
  vim.api.nvim_set_hl(0, "TripleBang", { fg = "#ffff00", bold = true })
end
vim.api.nvim_create_autocmd("ColorScheme", {
  callback = function(ev)
    apply_extras()
    pcall(vim.fn.writefile, { ev.match }, scheme_file)
  end,
})
local saved = vim.fn.filereadable(scheme_file) == 1 and vim.fn.readfile(scheme_file)[1] or "nightfox"
if not pcall(vim.cmd.colorscheme, saved) then vim.cmd.colorscheme("nightfox") end

----------------------------------------------------------------------------------------------------
-- Autocommands
----------------------------------------------------------------------------------------------------
local au = vim.api.nvim_create_autocmd

-- Highlights matched in every window: {{{ }}}, !!! lines, and ==text== in markdown.
au({ "BufWinEnter", "WinEnter" }, {
  callback = function()
    if vim.w.nick_matches then return end
    vim.w.nick_matches = true
    vim.fn.matchadd("TripleBrace", "{{{")
    vim.fn.matchadd("TripleBrace", "}}}")
    vim.fn.matchadd("TripleBang", "^!!!.*")
  end,
})
au("FileType", {
  pattern = "markdown",
  callback = function() vim.fn.matchadd("MarkdownHighlightText", "==[^=]\\+==") end,
})

-- Auto-save: write the file when you leave insert mode or change text in normal mode,
-- and when nvim loses focus. Only real, named, changed files.
au({ "InsertLeave", "TextChanged", "FocusLost" }, {
  callback = function(ev)
    local b = vim.bo[ev.buf]
    if b.modifiable and not b.readonly and b.buftype == "" and vim.api.nvim_buf_get_name(ev.buf) ~= "" and not vim.b[ev.buf].autosave_off then
      vim.api.nvim_buf_call(ev.buf, function() vim.cmd("silent! update") end)
    end
  end,
})

-- Leaving without keeping changes (auto-save has already written them):
-- Space u o puts the file back as it was when opened (undo history, then written);
-- Space a t turns auto-save off and on for this file (off: :q! leaves without saving, as usual).
au("BufReadPost", { callback = function(ev)   -- after the undo history is loaded
  vim.schedule(function() if vim.api.nvim_buf_is_valid(ev.buf) then vim.b[ev.buf].opened_at = vim.api.nvim_buf_call(ev.buf, vim.fn.changenr) end end)
end })
vim.keymap.set("n", "<leader>uo", function()
  local n = vim.b.opened_at
  if not n then print("not known how this file was when opened"); return end
  vim.cmd("undo " .. n); vim.cmd("silent! update")
  print("back to how it was when opened (Space u o again does nothing; u / Ctrl+r still move through the history)")
end, { desc = "undo back to how the file was when opened" })
vim.keymap.set("n", "<leader>at", function()
  vim.b.autosave_off = not vim.b.autosave_off
  print(vim.b.autosave_off and "auto-save OFF for this file (:q! leaves without saving)" or "auto-save ON for this file")
end, { desc = "auto-save off / on for this file" })

-- Swap files (Q97a, 2026-12-06): kept, because they show when a file is open in another nvim.
-- Open in another running nvim: this one opens it read-only, with a message (no overwriting each other).
-- A stale swap (its nvim gone) with nothing unsaved: deleted without asking (auto-save keeps the file current).
-- A stale swap with unsaved changes (a crash mid-edit): nvim's usual question, so they can be recovered.
for _, g in ipairs({ "nvim.swapfile", "nvim_swapfile" }) do pcall(vim.api.nvim_del_augroup_by_name, g) end  -- nvim's own: "edit anyway"
au("SwapExists", {
  callback = function()
    local info = vim.fn.swapinfo(vim.v.swapname)
    local pid = tonumber(info.pid) or 0
    if pid > 0 and vim.uv.kill(pid, 0) == 0 then
      vim.v.swapchoice = "o"
      vim.schedule(function()
        vim.notify("Already open in another nvim (process " .. pid .. "): read-only here.", vim.log.levels.WARN)
      end)
    elseif (tonumber(info.dirty) or 0) == 0 then
      vim.v.swapchoice = "d"
    end
  end,
})

-- Pick up changes made to the file elsewhere (tmux focus-events makes FocusGained work).
au({ "FocusGained", "BufEnter" }, { command = "silent! checktime" })

-- Briefly highlight what was just yanked.
au("TextYankPost", { callback = function() vim.hl.on_yank({ timeout = 200 }) end })

-- Language servers: when one attaches, turn on completion as you type.
au("LspAttach", {
  callback = function(ev)
    local client = vim.lsp.get_client_by_id(ev.data.client_id)
    if client and client:supports_method("textDocument/completion") then
      vim.lsp.completion.enable(true, client.id, ev.buf, { autotrigger = true })
    end
  end,
})

----------------------------------------------------------------------------------------------------
-- Keys (plugin keys are in lua/plugins.lua, next to their plugin)
----------------------------------------------------------------------------------------------------
local map = function(mode, lhs, rhs, desc) vim.keymap.set(mode, lhs, rhs, { desc = desc, silent = true }) end

-- Config
map("n", "<leader>ev", "<cmd>edit $MYVIMRC<cr>", "edit the config (init.lua)")
map("n", "<leader>ep", "<cmd>edit " .. vim.fn.stdpath("config") .. "/lua/plugins.lua<cr>", "edit the plugin list")
map("n", "<leader>sv", "<cmd>source $MYVIMRC<cr>", "reload the config")

-- System clipboard: as before, type "+ first ("+y, "+p). (Nick, 2026-12-05: keep it as it is for now.)

-- Language servers (nvim's own keys also work: grn rename, gra actions, grr references, K hover)
map("n", "gd", vim.lsp.buf.definition, "go to definition")
map("n", "<leader>lf", function() vim.lsp.buf.format({ async = true }) end, "format the file")
map("n", "<leader>ld", vim.diagnostic.open_float, "show the problem under the cursor")
map("n", "<leader>ll", vim.diagnostic.setloclist, "list the problems in this file")

-- Clear search highlighting
map("n", "<Esc>", "<cmd>nohlsearch<cr>", "clear search highlight")
