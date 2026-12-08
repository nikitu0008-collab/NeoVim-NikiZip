return {
  {
    "williamboman/mason.nvim",
    build = ":MasonUpdate",
    opts = {},
  },

  {
    "WhoIsSethDaniel/mason-tool-installer.nvim",
    dependencies = { "williamboman/mason.nvim" },
    opts = {
      ensure_installed = {
        "clangd",
        "clang-format",
        "clang-tidy",
        "codelldb",
        "netcoredbg",
        "csharp-language-server",
        "csharpier",
        "rust-analyzer",
        "lua-language-server",
        "stylua",
      },
      auto_update = false,
      run_on_start = true,
    },
  },

  {
    "neovim/nvim-lspconfig",
    dependencies = {
      "hrsh7th/cmp-nvim-lsp",
      "p00f/clangd_extensions.nvim",
    },
    config = function()
      local capabilities = require("cmp_nvim_lsp").default_capabilities()

      -- One attach handler for every language server instead of overriding the
      -- per-server `on_attach` callbacks shipped by nvim-lspconfig.
      vim.api.nvim_create_autocmd("LspAttach", {
        group = vim.api.nvim_create_augroup("NikiZipLsp", { clear = true }),
        callback = function(args)
          local bufnr = args.buf
          local function map(mode, lhs, rhs, desc)
            vim.keymap.set(mode, lhs, rhs, { buffer = bufnr, desc = desc })
          end

          map("n", "gd", vim.lsp.buf.definition, "Go to definition")
          map("n", "gD", vim.lsp.buf.declaration, "Go to declaration")
          map("n", "gr", vim.lsp.buf.references, "References")
          map("n", "K", vim.lsp.buf.hover, "Hover documentation")
          map("n", "<leader>ca", vim.lsp.buf.code_action, "Code action")
          map("n", "<leader>cr", vim.lsp.buf.rename, "Rename symbol")
          map("n", "<leader>cd", vim.diagnostic.open_float, "Line diagnostics")
          map("n", "]d", function()
            vim.diagnostic.jump({ count = 1 })
          end, "Next diagnostic")
          map("n", "[d", function()
            vim.diagnostic.jump({ count = -1 })
          end, "Previous diagnostic")
        end,
      })

      -- clangd's defaults (root markers, capabilities, source/header commands)
      -- are kept; only the command line is customised.
      vim.lsp.config("clangd", {
        cmd = { "clangd", "--background-index", "--enable-config" },
        capabilities = capabilities,
      })

      -- The defaults already know how to locate *.sln / *.csproj workspaces.
      vim.lsp.config("csharp_ls", {
        capabilities = capabilities,
      })

      vim.lsp.config("lua_ls", {
        capabilities = capabilities,
        settings = {
          Lua = {
            runtime = { version = "LuaJIT" },
            diagnostics = { globals = { "vim" } },
            workspace = {
              library = vim.api.nvim_get_runtime_file("", true),
              checkThirdParty = false,
            },
            telemetry = { enable = false },
          },
        },
      })

      vim.lsp.enable({ "clangd", "csharp_ls", "lua_ls" })
    end,
  },
}
