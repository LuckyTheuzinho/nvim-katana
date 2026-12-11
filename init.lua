-- Desativa o netrw como Explorer padrão
vim.g.loaded_netrw = 1
vim.g.loaded_netrwPlugin = 1

--Define a tecla space como leader.
vim.g.mapleader = " "
vim.g.maplocalleader = " "

require("config.lazy")
require("config.keymaps")
require("config.options")
require("autocmds.autocompiler")
