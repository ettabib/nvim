require "nvchad.autocmds"

local function definition_skipping_using()
  vim.lsp.buf.definition({
    on_list = function(list)
      local items = vim.tbl_filter(function(item) return not item.text:match("^%s*using%s") end, list.items)
      if #items == 0 then items = list.items end
      if #items == 1 then
        vim.cmd("normal! m'")
        vim.cmd.edit(vim.fn.fnameescape(items[1].filename))
        vim.api.nvim_win_set_cursor(0, { items[1].lnum, items[1].col - 1 })
        return
      end
      vim.fn.setqflist({}, " ", { title = list.title, items = items })
      vim.cmd("Trouble qflist open focus=true")
    end,
  })
end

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
    map("grd", definition_skipping_using, "LSP: definition (skip using)")
    vim.schedule(function() map("gd", definition_skipping_using, "LSP: definition (skip using)") end)
    map("gry", "<cmd>Trouble lsp_type_definitions focus=true<cr>", "LSP: type defs (Trouble)")
  end,
})
