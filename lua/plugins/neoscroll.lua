return {
  {
    "karb94/neoscroll.nvim",
    event = "VeryLazy",
    opts = {
      -- <C-d>/<C-u> are handled by config/keymaps.lua (they centre the cursor)
      mappings = { "<C-b>", "<C-f>" },
      hide_cursor = true,
      stop_eof = true,
      easing = "linear",
    },
  },
}
