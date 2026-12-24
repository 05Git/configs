vim.opt.completeopt = {
  "menuone",
  "noselect",
  "popup",
}

vim.api.nvim_create_autocmd("LspAttach", {
  callback = function(ev)
    local client = vim.lsp.get_client_by_id(ev.data.client_id)
    if client and client:supports_method("textDocument/completion") then
      vim.lsp.completion.enable(true, client.id, ev.buf, { autotrigger = false })
    end
  end,
})

vim.keymap.set("i", "<C-i>", vim.lsp.completion.get, { desc = "LSP completion" })
