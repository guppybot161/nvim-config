local map = vim.keymap.set

-- Better window navigation
map("n", "<C-h>", "<C-w>h", { desc = "Move to left window" })
map("n", "<C-j>", "<C-w>j", { desc = "Move to lower window" })
map("n", "<C-k>", "<C-w>k", { desc = "Move to upper window" })
map("n", "<C-l>", "<C-w>l", { desc = "Move to right window" })

-- Window resize
map("n", "<C-Up>",    ":resize +2<CR>",          { silent = true })
map("n", "<C-Down>",  ":resize -2<CR>",          { silent = true })
map("n", "<C-Left>",  ":vertical resize -2<CR>", { silent = true })
map("n", "<C-Right>", ":vertical resize +2<CR>", { silent = true })

-- Buffer navigation
map("n", "<S-l>", ":bnext<CR>",     { silent = true, desc = "Next buffer" })
map("n", "<S-h>", ":bprevious<CR>", { silent = true, desc = "Prev buffer" })
map("n", "<leader>bd", ":bdelete<CR>", { silent = true, desc = "Delete buffer" })

-- Save / quit
map("n", "<leader>w", ":w<CR>",  { silent = true, desc = "Save" })
map("n", "<leader>q", ":q<CR>",  { silent = true, desc = "Quit" })
map("n", "<leader>Q", ":qa!<CR>", { silent = true, desc = "Quit all (no save)" })

-- Clear search highlight
map("n", "<leader>/", ":nohlsearch<CR>", { silent = true, desc = "Clear highlights" })

-- Stay in indent mode in visual
map("v", "<", "<gv", { desc = "Indent left" })
map("v", ">", ">gv", { desc = "Indent right" })

-- Move lines up/down in visual mode
map("v", "<A-j>", ":m .+1<CR>==", { silent = true })
map("v", "<A-k>", ":m .-2<CR>==", { silent = true })

-- Paste without overwriting register
map("v", "p", '"_dP', { desc = "Paste without yanking" })

-- Yank to system clipboard
map({ "n", "v" }, "<leader>y", '"+y', { desc = "Yank to clipboard" })
map("n", "<leader>Y", '"+Y',          { desc = "Yank line to clipboard" })
