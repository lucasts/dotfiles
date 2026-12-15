-- Neovim config, trimmed from juanibiapina/dotfiles.
-- Juan's setup uses vim-plug + Nix-built plugins; this one uses lazy.nvim, which installs
-- itself and the plugins on first launch. Plugins live in lua/plugins.lua.

vim.g.mapleader = " "
vim.g.maplocalleader = " "

require("options")
require("keymaps")

-- Bootstrap lazy.nvim
local lazypath = vim.fn.stdpath("data") .. "/lazy/lazy.nvim"
if not vim.uv.fs_stat(lazypath) then
  vim.fn.system({ "git", "clone", "--filter=blob:none", "--branch=stable",
    "https://github.com/folke/lazy.nvim.git", lazypath })
end
vim.opt.rtp:prepend(lazypath)

require("lazy").setup("plugins", {
  install = { colorscheme = { "tokyonight" } },
  change_detection = { notify = false },
})

require("lsp")
