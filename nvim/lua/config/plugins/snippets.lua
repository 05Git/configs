return {
  {
    "nvim-mini/mini.snippets",
    config = function()
      local snippets = require("mini.snippets")

      snippets.setup({
        snippets = {
          -- TODO: Load snippets by ft
          snippets.gen_loader.from_file(vim.fn.stdpath("config") .. "/snippets/global.json"),
          snippets.gen_loader.from_lang(),
        },
      })
    end,
  },
}
