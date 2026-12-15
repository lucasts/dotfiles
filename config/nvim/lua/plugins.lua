-- The plugins kept from Juan's list (he has ~70; Ruby/Rails, notes, tests, AI and
-- niche ones are dropped). :Lazy shows status, :Lazy update updates them.
return {
  -- Look
  { "folke/tokyonight.nvim", lazy = false, priority = 1000,
    config = function() vim.cmd.colorscheme("tokyonight-moon") end },
  { "nvim-lualine/lualine.nvim", dependencies = { "nvim-tree/nvim-web-devicons" },
    opts = { options = { theme = "tokyonight", globalstatus = true } } },
  { "folke/which-key.nvim", event = "VeryLazy", opts = { preset = "helix" } },
  { "j-hui/fidget.nvim", opts = {} }, -- LSP progress

  -- Find & navigate
  { "nvim-telescope/telescope.nvim", cmd = "Telescope",
    dependencies = { "nvim-lua/plenary.nvim" },
    opts = { defaults = { file_ignore_patterns = { "^.git/", "node_modules/" } } } },
  { "nvim-neo-tree/neo-tree.nvim", branch = "v3.x", cmd = "Neotree",
    dependencies = { "nvim-lua/plenary.nvim", "MunifTanjim/nui.nvim", "nvim-tree/nvim-web-devicons" },
    opts = { filesystem = { follow_current_file = { enabled = true },
                            filtered_items = { hide_dotfiles = false } } } },
  { "folke/trouble.nvim", cmd = "Trouble", opts = {} },

  -- Git
  { "lewis6991/gitsigns.nvim", event = "BufReadPre", opts = {} },
  { "tpope/vim-fugitive", cmd = { "Git", "GBrowse" }, dependencies = { "tpope/vim-rhubarb" } },

  -- Syntax (parsers are compiled with tree-sitter-cli from Homebrew)
  { "nvim-treesitter/nvim-treesitter", branch = "main", lazy = false, build = ":TSUpdate",
    config = function()
      local langs = { "bash", "css", "diff", "dockerfile", "html", "javascript", "json",
        "lua", "markdown", "markdown_inline", "nix", "python", "sql", "toml", "tsx",
        "typescript", "yaml", "mermaid", "gitcommit" }
      require("nvim-treesitter").install(langs)
      vim.api.nvim_create_autocmd("FileType", {
        callback = function(ev) pcall(vim.treesitter.start, ev.buf) end,
      })
    end },

  -- Completion
  { "saghen/blink.cmp", version = "1.*", event = "InsertEnter",
    opts = { keymap = { preset = "default" }, -- Ctrl-y accepts, Ctrl-n/p moves
             sources = { default = { "lsp", "path", "buffer" } } } },
  { "neovim/nvim-lspconfig" }, -- server defaults used by lua/lsp.lua

  -- Markdown: PRDs, specs and notes render nicely in the buffer
  { "MeanderingProgrammer/render-markdown.nvim", ft = "markdown",
    dependencies = { "nvim-treesitter/nvim-treesitter", "nvim-tree/nvim-web-devicons" }, opts = {} },

  -- Editing
  { "tpope/vim-surround" },
  { "tpope/vim-repeat" },
}
