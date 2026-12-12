-- secrets.lua: a file with a secret in it leaves no copies behind.
-- All about secrets (where they live, what protects them): docs/secrets/secrets_overview.md in the dotfiles repo
-- For files in ~/.config/secrets/ and any file named secrets_*, nvim keeps no swap
-- file, no undo file and no backup, and this nvim session won't save its history
-- file (shada: registers, marks, search and command history) when it closes, so a
-- yanked secret isn't kept. (The same as the `pass` password manager does for vim.)
-- Loaded by itself: nvim runs every file in ~/.config/nvim/plugin/ at start.
-- Still possible by hand: copying a secret to the system clipboard ("+y) puts it in
-- CopyQ's history.
vim.api.nvim_create_autocmd({ "BufNewFile", "BufReadPre" }, {
  pattern = { vim.fn.expand("~") .. "/.config/secrets/*", "*/secrets_*" },
  callback = function()
    vim.opt_local.swapfile = false
    vim.opt_local.undofile = false
    vim.opt_local.backup = false
    vim.opt_local.writebackup = false
    vim.o.shadafile = "NONE"
  end,
})
