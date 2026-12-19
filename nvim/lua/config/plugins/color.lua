local getOS = require("config.utils").getOS
local win_color = "mocha"
local default_color = "frappe"
return {
  {
    "catppuccin/nvim",
    name = "catppuccin",
    lazy = false,
    priority = 1000,
    config = function()
      require("catppuccin").setup({
        flavour = (getOS.getName() == "Windows") and win_color or default_color, -- latte = light, frappe/macchiato/mocha = dark
        no_italic = true, -- annnoying to look at
        integrations = {
          nvimtree = true,
        },
      })
      vim.cmd.colorscheme("catppuccin")
    end,
  },
}
