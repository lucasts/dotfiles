-- Leader maps follow Juan's groups (b buffer, f find, g git, l lsp, n tree, t trouble).
-- Press <Space> and wait: which-key shows them all.
local map = function(lhs, rhs, desc, mode)
  vim.keymap.set(mode or "n", lhs, rhs, { silent = true, desc = desc })
end

-- b: buffers
map("<leader>ba", "<cmd>b#<cr>", "Last buffer")
map("<leader>bd", "<cmd>bdelete<cr>", "Close buffer")
map("<leader>bc", function() vim.fn.setreg("+", vim.fn.expand("%:.")) end, "Copy relative path")

-- f: find (telescope)
map("<leader>ff", "<cmd>Telescope find_files hidden=true<cr>", "Find files")
map("<leader>fg", "<cmd>Telescope live_grep<cr>", "Grep in project")
map("<leader>fb", "<cmd>Telescope buffers<cr>", "Find buffer")
map("<leader>fs", "<cmd>Telescope git_status<cr>", "Changed files")
map("<leader>fh", "<cmd>Telescope help_tags<cr>", "Help")
map("<leader>fd", "<cmd>Telescope diagnostics<cr>", "Diagnostics")
map("<leader>fr", "<cmd>Telescope lsp_references<cr>", "References")
map("<leader>f/", "<cmd>Telescope current_buffer_fuzzy_find<cr>", "Search in buffer")
map("<leader>fj", "<cmd>%!jq .<cr>", "Format JSON with jq")

-- g: git
map("<leader>gb", "<cmd>Git blame<cr>", "Blame")
map("<leader>gB", "<cmd>GBrowse<cr>", "Open on GitHub", { "n", "v" })
map("<leader>gd", "<cmd>Gitsigns preview_hunk<cr>", "Preview hunk")
map("<leader>gn", "<cmd>Gitsigns next_hunk<cr>", "Next hunk")
map("<leader>gp", "<cmd>Gitsigns prev_hunk<cr>", "Previous hunk")
map("<leader>gu", "<cmd>Gitsigns reset_hunk<cr>", "Reset hunk")
map("<leader>gg", "<cmd>terminal lazygit<cr>i", "Lazygit")
map("<leader>gr", "<cmd>silent !gh browse --branch \"$(git branch --show-current)\"<cr>", "Open branch on GitHub")

-- l: LSP (also built in: grn rename, gra code action, grr references, K hover)
map("<leader>ld", vim.lsp.buf.definition, "Go to definition")
map("<leader>lf", vim.lsp.buf.format, "Format buffer")
map("<leader>lr", vim.lsp.buf.rename, "Rename")
map("<leader>la", vim.lsp.buf.code_action, "Code action")

-- n: file tree
map("<leader>nt", "<cmd>Neotree toggle<cr>", "Toggle file tree")
map("<leader>nf", "<cmd>Neotree reveal<cr>", "Reveal current file")
map("<leader>nn", "<cmd>nohlsearch<cr>", "Clear search highlight")

-- t: trouble
map("<leader>td", "<cmd>Trouble diagnostics toggle<cr>", "Diagnostics list")
map("<leader>ts", "<cmd>Trouble symbols toggle focus=false<cr>", "Symbols")

-- s: spellcheck (English / Portuguese)
map("<leader>se", "<cmd>setlocal spell spelllang=en_us<cr>", "Spell: English")
map("<leader>sp", "<cmd>setlocal spell spelllang=pt_br<cr>", "Spell: Portuguese")
map("<leader>sn", "<cmd>setlocal nospell<cr>", "Spell: off")

map("<leader>w", "<cmd>wall<cr>", "Write all")
map("<C-w>n", "<cmd>rightbelow vnew<cr>", "New vertical split")

-- Move through wrapped lines naturally
vim.keymap.set({ "n", "v" }, "j", "v:count == 0 ? 'gj' : 'j'", { expr = true, silent = true })
vim.keymap.set({ "n", "v" }, "k", "v:count == 0 ? 'gk' : 'k'", { expr = true, silent = true })
map("s", ":sort<cr>", "Sort lines", "v")
map("<Esc>", "<C-\\><C-n>", "Leave terminal mode", "t")
