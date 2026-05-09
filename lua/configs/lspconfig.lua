require("nvchad.configs.lspconfig").defaults()

local servers = { "html", "cssls", "clangd", "pyright" }
vim.lsp.enable(servers)

-- per-server options live in ~/.config/nvim/lsp/<name>.lua
-- read :h vim.lsp.config for changing options of lsp servers
