vim.g.mapleader = " "
vim.g.maplocalleader = " "

require("config.options")
vim.cmd.colorscheme("graphite")

require("config.autocmds")
require("config.lazy")
require("config.keymaps")

