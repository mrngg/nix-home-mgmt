--
-- options.lua
--
vim.loader.enable()

vim.g.loaded_netrw = 1
vim.g.loaded_netrwPlugin = 1

vim.opt.termguicolors = true

vim.g.mapleader = ' '
vim.g.maplocalleader = ' '

vim.o.clipboard = 'unnamedplus'

vim.o.number = true
vim.o.relativenumber = true

vim.o.signcolumn = 'yes'

vim.o.tabstop = 2
vim.o.shiftwidth = 2
vim.o.expandtab = true
vim.o.autoindent = true

vim.o.listchars = 'eol:¬,tab:>␣,space:·,trail:~,extends:>,precedes:<'

vim.o.ignorecase = true
vim.o.smartcase = true

vim.o.undofile = true

vim.o.updatetime = 300

vim.o.mouse = 'a'

