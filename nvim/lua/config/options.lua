local opt = vim.opt

opt.clipboard = "unnamedplus"
opt.mouse = "a"
opt.undofile = true
opt.undolevels = 5000
opt.updatetime = 200
opt.timeoutlen = 300
opt.confirm = true
opt.inccommand = "split"
opt.jumpoptions = "stack"
opt.matchpairs:append("<:>")

opt.grepprg = "rg --vimgrep"
opt.grepformat = "%f:%l:%c:%m"
opt.wildignore:append("*/.git/*,*/build/*")
opt.wildignorecase = true

opt.number = true
opt.relativenumber = true
opt.termguicolors = true
opt.winborder = "rounded"
opt.cursorline = true
opt.signcolumn = "yes"
opt.scrolloff = 8
opt.sidescrolloff = 8
opt.showmode = false
opt.laststatus = 3
opt.winminwidth = 5
opt.smoothscroll = true
opt.display = "truncate"

opt.ignorecase = true
opt.smartcase = true
opt.infercase = true

opt.tabstop = 4
opt.shiftwidth = 4
opt.softtabstop = -1
opt.expandtab = true
opt.shiftround = true

opt.splitright = true
opt.splitbelow = true
opt.virtualedit = "block"
opt.wrap = false
opt.tildeop = true

-- :set += replaces existing values for diffopt keys such as inline.
vim.cmd("set diffopt+=inline:word,linematch:60")
