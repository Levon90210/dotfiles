vim.g.mapleader = " "

vim.opt.background = "dark"
vim.opt.termguicolors = true
vim.opt.number = true
vim.opt.undofile = true

vim.cmd.colorscheme("graphite")

if vim.fn.executable("clangd") == 1 then
  vim.lsp.enable("clangd")
end

if vim.fn.executable("pyright-langserver") == 1 then
  vim.lsp.enable("pyright")
end

vim.pack.add({ { src = "https://github.com/ibhagwan/fzf-lua" } })

vim.keymap.set("n", "<leader>f", "<Cmd>FzfLua files<CR>", { desc = "Find files" })
vim.keymap.set("n", "<leader>g", "<Cmd>FzfLua live_grep<CR>", { desc = "Search project text" })
