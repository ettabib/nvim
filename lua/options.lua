require "nvchad.options"

local o = vim.o
o.number = true
o.relativenumber = true

-- Treesitter folds: za toggles, zM/zR close/open all; start fully open
o.foldmethod = "expr"
o.foldexpr = "v:lua.vim.treesitter.foldexpr()"
o.foldlevel = 99
