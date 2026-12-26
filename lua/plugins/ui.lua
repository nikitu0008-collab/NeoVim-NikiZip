return {
  {
    "catppuccin/nvim",
    name = "catppuccin",
    lazy = true,
    priority = 1000,
    opts = {
      flavour = "mocha",
      transparent_background = false,
      integrations = {
        alpha = true,
        bufferline = true,
        cmp = true,
        gitsigns = true,
        treesitter = true,
        telescope = { enabled = true },
        which_key = true,
        neotree = { enabled = true },
        lualine = true,
        mason = true,
        native_lsp = { enabled = true },
      },
    },
  },

  {
    "nvim-lualine/lualine.nvim",
    dependencies = { "nvim-tree/nvim-web-devicons" },
    opts = function()
      local lazy_status = require("lazy.status")

      return {
        options = {
          theme = "auto",
          globalstatus = true,
        },
        sections = {
          lualine_b = {
            { "branch" },
            { "diagnostics" },
          },
          lualine_x = {
            {
              lazy_status.updates,
              cond = lazy_status.has_updates,
            },
            { "encoding" },
            { "fileformat" },
            { "filetype" },
          },
        },
      }
    end,
    config = function(_, opts)
      require("lualine").setup(opts)

      vim.api.nvim_create_autocmd("ColorScheme", {
        group = vim.api.nvim_create_augroup("NikiZipLualineThemeSync", { clear = true }),
        callback = function()
          require("lualine").refresh()
        end,
      })
    end,
  },

  {
    "lukas-reineke/indent-blankline.nvim",
    main = "ibl",
    opts = {
      indent = { char = "▏" },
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
    "goolord/alpha-nvim",
    event = "VimEnter",
    dependencies = { "nvim-tree/nvim-web-devicons" },
    config = function()
      local alpha = require("alpha")
      local dashboard = require("alpha.themes.dashboard")

      dashboard.section.header.val = {
        [[                                                                     ]],
        [[       ███████████           █████      ██                     ]],
        [[      ███████████             █████                             ]],
        [[      ████████████████ ███████████ ███   ███████     ]],
        [[     ████████████████ ████████████ █████ ██████████████   ]],
        [[    █████████████████████████████ █████ █████ ████ █████   ]],
        [[  ██████████████████████████████████ █████ █████ ████ █████  ]],
        [[ ██████  ███ █████████████████ ████ █████ █████ ████ ██████ ]],
        [[ ██████   ██  ███████████████   ██ █████████████████ ]],
        [[ ██████   ██  ███████████████   ██ █████████████████ ]],
      }

      -- Telescope and Neo-tree are lazy-loaded on keymaps, so the dashboard
      -- buttons load them through `require` instead of `:Telescope`/`:Neotree`
      -- commands that do not exist yet.
      dashboard.section.buttons.val = {
        dashboard.button("n", "  New file", "<cmd>ene<CR>"),
        dashboard.button("f", "󰱼  Find file", "<cmd>lua require('telescope.builtin').find_files()<CR>"),
        dashboard.button("g", "  Live grep", "<cmd>lua require('telescope.builtin').live_grep()<CR>"),
        dashboard.button(
          "e",
          "  Toggle file explorer",
          "<cmd>lua require('neo-tree.command').execute({ toggle = true })<CR>"
        ),
        dashboard.button("r", "  Recent files", "<cmd>lua require('telescope.builtin').oldfiles()<CR>"),
        dashboard.button("q", "  Quit", "<cmd>qa<CR>"),
      }

      alpha.setup(dashboard.opts)

      vim.api.nvim_create_autocmd("FileType", {
        group = vim.api.nvim_create_augroup("NikiZipAlpha", { clear = true }),
        pattern = "alpha",
        command = "setlocal nofoldenable",
      })
    end,
  },

  {
    "folke/snacks.nvim",
    opts = {},
  },

  {
    "lewis6991/satellite.nvim",
    opts = {},
  },

  {
    "andweeb/presence.nvim",
    event = "VeryLazy",
    config = function()
      require("presence").setup({
        auto_update = true,
        neovim_image_text = "Neovim",
        main_image = "neovim",
        log_level = nil,
        debounce_timeout = 10,
        enable_line_number = false,
        blacklist = {},
        buttons = true,
        show_time = true,
      })
    end,
  },
}
