-- Markdown files: fold by heading, and an outline (Nick, 2026-12-06, reply 984).
-- Folds come from treesitter: each heading folds its section, sub-headings inside it.
-- Files open with everything unfolded (foldlevel 99). Keys: README.md, "Folding and outline".
local o = vim.opt_local
o.foldmethod = "expr"
o.foldexpr = "v:lua.vim.treesitter.foldexpr()"
o.foldlevel = 99
o.foldtext = ""             -- a folded heading shows as itself, colours kept

-- Space m f: switch this file between heading folds and {{{ }}} marker folds
vim.keymap.set("n", "<leader>mf", function()
  if vim.wo.foldmethod == "expr" then
    vim.wo.foldmethod = "marker"; print("folds: {{{ }}} markers")
  else
    vim.wo.foldmethod = "expr"; print("folds: headings")
  end
end, { buffer = true, desc = "markdown: fold by headings / by {{{ }}} markers" })

-- Outline: gO (nvim's own, 0.11+) lists the headings in a side window; Enter jumps.
