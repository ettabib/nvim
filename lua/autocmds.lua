require "nvchad.autocmds"

vim.api.nvim_create_autocmd("LspAttach", {
  callback = function(args)
    local client = vim.lsp.get_client_by_id(args.data.client_id)
    if client and client:supports_method("textDocument/inlayHint") then
      vim.lsp.inlay_hint.enable(true, { bufnr = args.buf })
    end

    local map = function(lhs, rhs, desc)
      vim.keymap.set("n", lhs, rhs, { buffer = args.buf, desc = desc, silent = true })
    end
    map("grr", "<cmd>Trouble lsp_references focus=true<cr>", "LSP: references (Trouble)")
    map("gri", "<cmd>Trouble lsp_implementations focus=true<cr>", "LSP: implementations (Trouble)")
    map("grd", "<cmd>Trouble lsp_definitions focus=true<cr>", "LSP: definitions (Trouble)")
    map("gry", "<cmd>Trouble lsp_type_definitions focus=true<cr>", "LSP: type defs (Trouble)")
  end,
})
