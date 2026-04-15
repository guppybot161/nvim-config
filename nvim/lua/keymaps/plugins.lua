local map = vim.keymap.set

-- NvimTree
map("n", "<leader>e", ":NvimTreeToggle<CR>", { silent = true, desc = "Toggle file tree" })

-- Telescope
map("n", "<leader>ff", "<cmd>Telescope find_files<CR>",  { desc = "Find files" })
map("n", "<leader>fg", "<cmd>Telescope live_grep<CR>",   { desc = "Live grep" })
map("n", "<leader>fb", "<cmd>Telescope buffers<CR>",     { desc = "Buffers" })
map("n", "<leader>fh", "<cmd>Telescope help_tags<CR>",   { desc = "Help tags" })
map("n", "<leader>fr", "<cmd>Telescope oldfiles<CR>",    { desc = "Recent files" })

-- LSP (set in lsp.lua on_attach, but defaults exposed here for which-key discovery)
-- gd        → go to definition
-- K         → hover docs
-- <leader>rn → rename
-- <leader>ca → code action
-- [d / ]d   → prev/next diagnostic
-- <leader>dl → diagnostic list (Telescope)

-- Gitsigns (set in gitsigns config, listed here for reference)
-- <leader>gh → preview hunk
-- <leader>gs → stage hunk
-- <leader>gr → reset hunk
-- <leader>gb → blame line
