-- Language servers are installed by Homebrew (nix/homebrew.nix); nvim-lspconfig supplies defaults.
vim.lsp.config("lua_ls", {
  settings = { Lua = { diagnostics = { globals = { "vim" } }, telemetry = { enable = false } } },
})

vim.lsp.enable({ "ts_ls", "pyright", "lua_ls", "bashls" })
