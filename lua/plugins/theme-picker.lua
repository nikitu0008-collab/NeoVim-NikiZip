return {
  "panghu-huang/theme-picker.nvim",
  lazy = false,
  dependencies = {
    "nvim-telescope/telescope.nvim",
    "catppuccin/nvim",
  },
  opts = {
    themes = {
      { name = "Catppuccin (Mocha)", colorscheme = "catppuccin-mocha" },
      { name = "Catppuccin (Macchiato)", colorscheme = "catppuccin-macchiato" },
      { name = "Catppuccin (Frappe)", colorscheme = "catppuccin-frappe" },
      { name = "Catppuccin (Latte)", colorscheme = "catppuccin-latte" },
      { name = "Koda", colorscheme = "koda" },
      { name = "Yorumi", colorscheme = "yorumi" },
    },
    picker = {
      layout_config = {
        width = 0.4,
        height = 0.6,
      },
    },
  },
  config = function(_, opts)
    require("theme-picker").setup(opts)

    local function open()
      require("theme-picker").open_theme_picker()
    end

    vim.api.nvim_create_user_command("Tp", open, { desc = "Open theme picker" })
    vim.api.nvim_create_user_command("ThemePicker", open, { desc = "Open theme picker" })
  end,
  keys = {
    {
      "<leader>tp",
      function()
        require("theme-picker").open_theme_picker()
      end,
      desc = "Theme picker",
    },
  },
}
