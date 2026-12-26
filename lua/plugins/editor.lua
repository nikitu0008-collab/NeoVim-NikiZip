return {
  {
    "numToStr/Comment.nvim",
    event = { "BufReadPost", "BufNewFile" },
    opts = {},
    keys = {
      {
        "<leader>/",
        function()
          require("Comment.api").toggle.linewise.current()
        end,
        desc = "Toggle comment",
      },
      {
        "<leader>/",
        "<esc><plug>(comment_toggle_linewise_visual)",
        mode = "x",
        desc = "Toggle comment",
      },
    },
  },

  {
    "kylechui/nvim-surround",
    version = "*",
    event = "VeryLazy",
    opts = {},
  },

  {
    "folke/flash.nvim",
    event = "VeryLazy",
    keys = {
      {
        "s",
        mode = { "n", "x", "o" },
        function()
          require("flash").jump()
        end,
        desc = "Flash jump",
      },
      {
        "S",
        mode = { "n", "x", "o" },
        function()
          require("flash").treesitter()
        end,
        desc = "Flash Treesitter",
      },
      {
        "gs",
        mode = { "n", "x" },
        function()
          require("flash").toggle()
        end,
        desc = "Toggle Flash search",
      },
    },
    opts = {
      label = { uppercase = false },
      jump = { autojump = true },
      highlight = { backdrop = true },
    },
  },

  {
    "folke/todo-comments.nvim",
    dependencies = { "nvim-lua/plenary.nvim", "nvim-telescope/telescope.nvim" },
    keys = {
      { "<leader>st", "<cmd>TodoTelescope<CR>", desc = "Todo list" },
    },
    opts = { signs = true },
    config = function(_, opts)
      require("todo-comments").setup(opts)
      -- `:TodoTelescope` delegates to `:Telescope todo-comments`.
      require("telescope").load_extension("todo-comments")
    end,
  },

  {
    "echasnovski/mini.move",
    version = false,
    opts = {},
  },

  {
    "catgoose/nvim-colorizer.lua",
    name = "nvim-colorizer-catgoose",
    config = function()
      require("colorizer").setup()
    end,
  },

  {
    "stevearc/dressing.nvim",
    event = "VeryLazy",
    opts = {},
  },
}
