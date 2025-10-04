vim.g.loaded_netrw = 1
vim.g.loaded_netrwPlugin = 1
vim.opt.termguicolors = true
vim.opt.number = true           -- enable absolute line numbers

require("config.keymap")
require("config.lazy")

vim.cmd[[colorscheme tokyonight]]
