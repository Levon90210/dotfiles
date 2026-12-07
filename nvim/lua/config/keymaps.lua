local key = vim.keymap.set

key("n", "<leader>w", "<cmd>update<CR>", { desc = "Save buffer if modified" })
key("n", "<leader>.", "<cmd>buffer #<CR>", { desc = "Switch to alternate buffer" })
key("n", "<Esc>", "<cmd>nohlsearch<CR>", { desc = "Clear search highlights" })

key("x", "<", "<gv", { silent = true, desc = "Indent left" })
key("x", ">", ">gv", { silent = true, desc = "Indent right" })

key("x", "J", ":m '>+1<CR>gv=gv", { silent = true, desc = "Move block down" })
key("x", "K", ":m '<-2<CR>gv=gv", { silent = true, desc = "Move block up" })
key("x", "p", "P", { desc = "Paste without overwriting register" })

key("n", "<leader>sv", "<C-w>v", { desc = "Split vertically" })
key("n", "<leader>sh", "<C-w>s", { desc = "Split horizontally" })
key("n", "<leader>se", "<C-w>=", { desc = "Equalize split sizes" })
key("n", "<leader>sx", "<cmd>close<CR>", { desc = "Close current split" })

key("n", "n", "nzzzv", { desc = "Next search match" })
key("n", "N", "Nzzzv", { desc = "Previous search match" })
