-- plugins.lua: every plugin, what it's for, when it loads, and its keys. Read by lazy.nvim (init.lua).
-- Add one: add a block here, restart nvim (lazy installs it). Update all: :Lazy update (then commit lazy-lock.json).
-- "Loads on ..." = lazy-loaded: not read at start-up, only when first needed, so nvim starts fast.

local function tb(fn, opts)  -- a telescope picker as a key action
  return function() require("telescope.builtin")[fn](opts or {}) end
end
local notes = vim.env.SECOND_BRAIN or (vim.env.HOME .. "/git_controlled/my_notes")

return {
  ------------------------------------------------------------------------------------------------
  -- Colour schemes (all kept as options; pick with Space f c, the choice is remembered)
  ------------------------------------------------------------------------------------------------
  { "EdenEast/nightfox.nvim", lazy = false, priority = 1000 },  -- the default (nightfox and its variants)
  { "folke/tokyonight.nvim", lazy = false, priority = 900 },
  { "ellisonleao/gruvbox.nvim", lazy = false, priority = 900 },
  { "sainnhe/everforest", lazy = false, priority = 900 },
  { "jeffkreeftmeijer/vim-dim", lazy = false, priority = 900 }, -- uses the terminal's own 16 colours

  ------------------------------------------------------------------------------------------------
  -- Finding things
  ------------------------------------------------------------------------------------------------
  { -- telescope: fuzzy finder inside nvim (files, text, open files, help, keys, colour schemes)
    "nvim-telescope/telescope.nvim",
    dependencies = { "nvim-lua/plenary.nvim" },
    cmd = "Telescope",
    keys = {
      { "<leader>ff", tb("find_files"), desc = "find a file (below the current folder)" },
      { "<leader>fg", tb("live_grep"), desc = "find text in files (below the current folder)" },
      { "<leader>fb", tb("buffers"), desc = "find an open file" },
      { "<leader>fo", tb("oldfiles"), desc = "find a recently opened file" },
      { "<leader>fn", tb("find_files", { cwd = notes, prompt_title = "Notes" }), desc = "find a note" },
      { "<leader>fN", tb("live_grep", { cwd = notes, prompt_title = "Text in notes" }), desc = "find text in notes" },
      { "<leader>fh", tb("help_tags"), desc = "find in nvim's help" },
      { "<leader>fc", tb("colorscheme", { enable_preview = true }), desc = "pick a colour scheme (remembered)" },
      { "<leader>fk", tb("keymaps"), desc = "find a key mapping" },
      { "<leader>?", tb("keymaps"), desc = "list every key mapping (with descriptions)" },
    },
    opts = {
      defaults = {
        path_display = { "truncate" },
        layout_strategy = "horizontal",
        layout_config = { width = 0.95 },
      },
    },
  },
  { -- fzf.vim: the fzf you use in the shell, inside nvim (Space z ...)
    "junegunn/fzf.vim",
    dependencies = { { "junegunn/fzf", build = ":call fzf#install()" } },
    cmd = { "Files", "Rg", "Buffers", "History", "Lines" },
    keys = {
      { "<leader>zf", "<cmd>Files<cr>", desc = "fzf: a file" },
      { "<leader>zg", "<cmd>Rg<cr>", desc = "fzf: text in files" },
      { "<leader>zb", "<cmd>Buffers<cr>", desc = "fzf: an open file" },
      { "<leader>zh", "<cmd>History<cr>", desc = "fzf: a recent file" },
      { "<leader>zl", "<cmd>Lines<cr>", desc = "fzf: a line in the open files" },
    },
  },
  { -- harpoon: mark a few files and jump straight to them
    "ThePrimeagen/harpoon",
    branch = "harpoon2",
    dependencies = { "nvim-lua/plenary.nvim" },
    keys = {
      { "<leader>ha", function() require("harpoon"):list():add() end, desc = "harpoon: add this file" },
      { "<leader>hh", function() local h = require("harpoon"); h.ui:toggle_quick_menu(h:list()) end, desc = "harpoon: menu" },
      { "<leader>1", function() require("harpoon"):list():select(1) end, desc = "harpoon: file 1" },
      { "<leader>2", function() require("harpoon"):list():select(2) end, desc = "harpoon: file 2" },
      { "<leader>3", function() require("harpoon"):list():select(3) end, desc = "harpoon: file 3" },
      { "<leader>4", function() require("harpoon"):list():select(4) end, desc = "harpoon: file 4" },
      { "<leader>5", function() require("harpoon"):list():select(5) end, desc = "harpoon: file 5" },
      { "<leader>hn", function() require("harpoon"):list():next() end, desc = "harpoon: next file" },
      { "<leader>hp", function() require("harpoon"):list():prev() end, desc = "harpoon: previous file" },
    },
    config = function() require("harpoon"):setup({ settings = { save_on_toggle = true } }) end,
  },

  ------------------------------------------------------------------------------------------------
  -- Help with keys
  ------------------------------------------------------------------------------------------------
  { -- which-key: press Space (or g, ], etc.) and wait: it shows every key that follows and what it does
    "folke/which-key.nvim",
    event = "VeryLazy",
    opts = {
      spec = {
        { "<leader>f", group = "find (telescope)" },
        { "<leader>z", group = "find (fzf)" },
        { "<leader>h", group = "harpoon" },
        { "<leader>l", group = "language server" },
        { "<leader>g", group = "git" },
        { "<leader>e", group = "edit config" },
        { "<leader>o", group = "obsidian notes" },
        { "<leader>s", group = "source / session" },
        { "<leader>m", group = "markdown" },
        { "<leader>u", group = "undo" },
        { "<leader>a", group = "auto-save" },
      },
    },
  },

  ------------------------------------------------------------------------------------------------
  -- Markdown and notes
  ------------------------------------------------------------------------------------------------
  { -- treesitter: understands the structure of code and markdown (colours, folds); parsers listed below
    "nvim-treesitter/nvim-treesitter",
    branch = "main",
    lazy = false,
    build = ":TSUpdate",
    config = function()
      local want = { "bash", "python", "lua", "markdown", "markdown_inline", "json", "yaml", "html", "scheme", "vim", "vimdoc" }
      pcall(function() require("nvim-treesitter").install(want) end)  -- installs missing ones (needs the tree-sitter CLI)
      vim.api.nvim_create_autocmd("FileType", {
        callback = function() pcall(vim.treesitter.start) end,  -- colours from treesitter where a parser exists
      })
    end,
  },
  { -- render-markdown: draws headings, tables, lists and code blocks nicely, in the file itself
    "MeanderingProgrammer/render-markdown.nvim",
    ft = "markdown",
    dependencies = { "nvim-treesitter/nvim-treesitter", "nvim-tree/nvim-web-devicons" },
    opts = { latex = { enabled = false } },  -- no LaTeX in the notes (and no LaTeX tools installed)
  },
  { -- obsidian.nvim: follow [[links]], see backlinks, search notes, in nvim (notes = $SECOND_BRAIN)
    "obsidian-nvim/obsidian.nvim",
    version = "*",
    ft = "markdown",
    cmd = "Obsidian",
    dependencies = { "nvim-lua/plenary.nvim" },
    keys = {
      { "<leader>ob", "<cmd>Obsidian backlinks<cr>", desc = "obsidian: notes that link here" },
      { "<leader>ol", "<cmd>Obsidian links<cr>", desc = "obsidian: links in this note" },
      { "<leader>os", "<cmd>Obsidian search<cr>", desc = "obsidian: search notes" },
      { "<leader>oq", "<cmd>Obsidian quick_switch<cr>", desc = "obsidian: open a note by name" },
    },
    opts = {
      legacy_commands = false,
      workspaces = { { name = "notes", path = notes } },
      ui = { enable = false },              -- render-markdown draws the markdown
      frontmatter = { enabled = false },    -- never add a header block to notes (Logseq and Obsidian files stay as they are)
      picker = { name = "telescope.nvim" },
    },
  },
  { "junegunn/goyo.vim", cmd = "Goyo" },  -- distraction-free writing (:Goyo)

  ------------------------------------------------------------------------------------------------
  -- Git
  ------------------------------------------------------------------------------------------------
  { -- gitsigns: marks added, changed and removed lines in the margin, in git repos
    "lewis6991/gitsigns.nvim",
    event = { "BufReadPre", "BufNewFile" },
    opts = {
      on_attach = function(buf)
        local gs = require("gitsigns")
        local m = function(l, r, d) vim.keymap.set("n", l, r, { buffer = buf, desc = d }) end
        m("]h", function() gs.nav_hunk("next") end, "git: next change")
        m("[h", function() gs.nav_hunk("prev") end, "git: previous change")
        m("<leader>gp", gs.preview_hunk, "git: show this change")
        m("<leader>gb", gs.blame_line, "git: who changed this line")
        m("<leader>gr", gs.reset_hunk, "git: undo this change")
      end,
    },
  },

  ------------------------------------------------------------------------------------------------
  -- Language servers (errors as you type, go to definition, completion, formatting)
  ------------------------------------------------------------------------------------------------
  { -- mason: installs the language servers (:Mason to see them)
    "mason-org/mason.nvim",
    cmd = "Mason",
    opts = {},
  },
  { -- mason-lspconfig: installs the servers below if missing, and turns them on
    "mason-org/mason-lspconfig.nvim",
    event = { "BufReadPre", "BufNewFile" },
    dependencies = { "mason-org/mason.nvim", "neovim/nvim-lspconfig" },
    config = function()
      require("mason").setup()
      vim.lsp.config("lua_ls", { settings = { Lua = { diagnostics = { globals = { "vim" } } } } })
      require("mason-lspconfig").setup({
        -- bash (needs npm), Python (basedpyright for types, ruff for style and formatting), Lua, Markdown
        ensure_installed = { "bashls", "basedpyright", "ruff", "lua_ls", "marksman" },
        automatic_enable = true,
      })
    end,
  },

  ------------------------------------------------------------------------------------------------
  -- Sessions
  ------------------------------------------------------------------------------------------------
  { -- vim-obsession: :Obsess keeps a Session.vim up to date, so tmux-resurrect can reopen nvim as it was
    "tpope/vim-obsession",
    cmd = "Obsess",
    keys = { { "<leader>ss", "<cmd>Obsess<cr>", desc = "session: start (or stop) saving this session" } },
  },

  ------------------------------------------------------------------------------------------------
  -- Kept as options, turned off (Nick, 2026-12-05: "might use them in future"). Set enabled = true to use.
  ------------------------------------------------------------------------------------------------
  { "zk-org/zk-nvim", enabled = false },        -- zk notes (zk isn't in use now)
  { "nvim-orgmode/orgmode", enabled = false },  -- org-mode files
  { "xvzc/chezmoi.nvim", enabled = false },     -- edit chezmoi-managed files
}
