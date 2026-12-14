require("nvchad.configs.lspconfig").defaults()

vim.api.nvim_create_autocmd("LspAttach", {
  callback = function(args)
    local client = vim.lsp.get_client_by_id(args.data.client_id)
    if client and client.name == "clangd" then
      client.server_capabilities.inlayHintProvider = false
      if vim.lsp.inlay_hint then
        vim.lsp.inlay_hint.enable(false, { bufnr = args.buf })
      end
    end
  end,
})

local servers = { "html", "cssls", "clangd", "pyright" }
vim.lsp.enable(servers)

-- per-server options live in ~/.config/nvim/after/lsp/<name>.lua
-- (after/ so they override nvim-lspconfig's own lsp/<name>.lua)
-- read :h vim.lsp.config for changing options of lsp servers
