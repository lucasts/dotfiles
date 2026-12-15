local o = vim.o

o.mouse = "a"
o.clipboard = "unnamedplus" -- share the macOS clipboard

-- Indentation: 2 spaces
o.expandtab = true
o.tabstop = 2
o.shiftwidth = 2
o.breakindent = true

-- Save automatically when switching buffers or leaving Neovim (Juan's habit)
o.autowriteall = true
o.autoread = true
vim.api.nvim_create_autocmd({ "FocusLost", "BufLeave" }, { command = "silent! wall" })

-- No swap files; persistent undo instead
o.swapfile = false
o.undofile = true

-- Search
o.ignorecase = true
o.smartcase = true

-- UI
o.termguicolors = true
o.number = true
o.signcolumn = "yes"
o.cursorline = true
o.scrolloff = 3
o.splitright = true
o.splitbelow = true
o.updatetime = 200
o.wrap = true
o.linebreak = true -- wrap at word boundaries: nicer for markdown docs

vim.diagnostic.config({ virtual_text = true, severity_sort = true })
