return {
  {
    "nvim-mini/mini.pairs",
    event = "VeryLazy",
    opts = {
      modes = { insert = true, command = false, terminal = false },
      -- skip autopair when next character is one of these
      -- skip_next = [=[[%w%%%'%[%"%.%`%$]]=],
      mappings = {
        ["("] = { action = "open", pair = "()", neigh_pattern = "^[^\\]" },
        ["["] = { action = "open", pair = "[]", neigh_pattern = "^[^\\]" },
        ["{"] = { action = "open", pair = "{}", neigh_pattern = "^[^\\]" },

        [")"] = { action = "close", pair = "()", neigh_pattern = "^[^\\]" },
        ["]"] = { action = "close", pair = "[]", neigh_pattern = "^[^\\]" },
        ["}"] = { action = "close", pair = "{}", neigh_pattern = "^[^\\]" },

        ['"'] = { action = "closeopen", pair = '""', neigh_pattern = "^[^\\]", register = { cr = false } },
        ["'"] = { action = "closeopen", pair = "''", neigh_pattern = "^[^%a\\]", register = { cr = false } },
        ["`"] = { action = "closeopen", pair = "``", neigh_pattern = "^[^\\]", register = { cr = false } },
      },
      -- skip autopair when the cursor is inside these treesitter nodes
      skip_ts = { "string" },
      -- skip autopair when next character is closing pair
      -- and there are more closing pairs than opening pairs
      skip_unbalanced = true,
      -- better deal with markdown code blocks
      markdown = true,
    },
  },
  { "nvim-mini/mini.splitjoin", opts = {} },
  {
    "nvim-mini/mini.files",
    lazy = false,
    opts = {
      options = {
        use_as_default_explorer = true,
      },
    },
  },
}
