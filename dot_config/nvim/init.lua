vim.g.mapleader = " "
vim.g.maplocalleader = " "

-- general options
require('options')
require('colorscheme')

-- plugins, duh
require('plugins')

-- treesitter
require('treesitter')

-- language servers
require('lsp')

-- how to deal with warnings and errors
require('diagnostics')

-- keymaps (needs plugins loaded first)
require('keymaps')
