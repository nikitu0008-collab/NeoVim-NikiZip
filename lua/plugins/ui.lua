return {
  {
    "catppuccin/nvim",
    name = "catppuccin",
    priority = 1000,
    opts = {
      flavour = "mocha",
      transparent_background = false,
      integrations = {
        cmp = true,
        gitsigns = true,
        treesitter = true,
        telescope = { enabled = true },
        which_key = true,
        neotree = { enabled = true },
        lualine = true,
        dashboard = true,
        mason = true,
        native_lsp = { enabled = true },
      },
    },
    config = function(_, opts)
      require("catppuccin").setup(opts)
      vim.cmd.colorscheme("catppuccin")
    end,
  },

  -- Extra colorschemes available from the theme picker (<leader>tp)
  {
    "oskarnurm/koda.nvim",
    name = "koda",
  },
  {
    "yorumicolors/yorumi.nvim",
  },

  {
    "nvim-lualine/lualine.nvim",
    dependencies = { "nvim-tree/nvim-web-devicons" },
    opts = {
      options = {
        theme = "catppuccin-mocha",
        globalstatus = true,
      },
    },
  },

  {
    "lukas-reineke/indent-blankline.nvim",
    main = "ibl",
    opts = {
      indent = { char = "�" },
      scope = { enabled = true },
    },
  },

  {
    "folke/which-key.nvim",
    event = "VeryLazy",
    opts = {
      preset = "classic",
      delay = 300,
      spec = {
        { "<leader>c", group = "code" },
        { "<leader>d", group = "debug" },
        { "<leader>f", group = "find" },
        { "<leader>g", group = "git" },
        { "<leader>m", group = "cmake" },
        { "<leader>s", group = "split" },
        { "<leader>t", group = "terminal" },
        { "<leader>w", group = "write" },
        { "<leader>x", group = "diagnostics" },
      },
    },
    keys = {
      {
        "<leader>?",
        function()
          require("which-key").show({ global = false })
        end,
        desc = "Buffer local keymaps",
      },
    },
  },

  {
    "nvimdev/dashboard-nvim",
    event = "VimEnter",
    dependencies = { "nvim-tree/nvim-web-devicons" },
    config = function()
      require("dashboard").setup({
        theme = "doom",
        config = {
          header = {
            "",
            "   _   _ _ _    _ ______ _       ",
            "  | \\ | (_) | _(_)___  (_) |_ __ ",
            "  |  \\| | | |/ / |  / /| | | '_ \\",
            "  | |\\  | |   <| | / / | | | |_) |",
            "  |_| \\_|_|_|\\_\\_|/_/  |_|_| .__/",
            "                           |_|    ",
            "",
            "       NeoVim-NikiZip",
            "   C++ • Rust • C# • Backend",
            "",
          },
          center = {
            {
              icon = "  ",
              desc = "Find file",
              key = "f",
              action = function()
                require("telescope.builtin").find_files()
              end,
            },
            { icon = "  ", desc = "New file", key = "n", action = "ene" },
            {
              icon = "  ",
              desc = "Recent files",
              key = "r",
              action = function()
                require("telescope.builtin").oldfiles()
              end,
            },
            { icon = "  ", desc = "Quit", key = "q", action = "qa" },
          },
        },
      })
    end,
  },
}
