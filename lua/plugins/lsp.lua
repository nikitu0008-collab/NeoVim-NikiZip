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
          local client = vim.lsp.get_client_by_id(args.data.client_id)

          local function map(mode, lhs, rhs, desc)
            vim.keymap.set(mode, lhs, rhs, { buffer = bufnr, desc = desc })
          end

          local function telescope_builtin(name, opts)
            return function()
              local ok, builtin = pcall(require, "telescope.builtin")
              if ok and builtin[name] then
                builtin[name](opts or {})
              else
                vim.lsp.buf[name]()
              end
            end
          end

          map("n", "gd", telescope_builtin("lsp_definitions"), "Go to definition")
          map("n", "gD", vim.lsp.buf.declaration, "Go to declaration")
          map("n", "gr", telescope_builtin("lsp_references"), "References")
          map("n", "gI", telescope_builtin("lsp_implementations"), "Go to implementation")
          map("n", "gy", telescope_builtin("lsp_type_definitions"), "Type definition")
          map("n", "K", vim.lsp.buf.hover, "Hover documentation")
          map("n", "gK", vim.lsp.buf.signature_help, "Signature help")
          map("i", "<C-k>", vim.lsp.buf.signature_help, "Signature help")
          map("n", "<leader>ca", vim.lsp.buf.code_action, "Code action")
          map("n", "<leader>cr", vim.lsp.buf.rename, "Rename symbol")
          map("n", "<leader>cd", vim.diagnostic.open_float, "Line diagnostics")
          map("n", "<leader>cs", telescope_builtin("lsp_document_symbols"), "Document symbols")
          map("n", "<leader>cS", telescope_builtin("lsp_dynamic_workspace_symbols"), "Workspace symbols")
          map("n", "]d", function()
            vim.diagnostic.jump({ count = 1 })
          end, "Next diagnostic")
          map("n", "[d", function()
            vim.diagnostic.jump({ count = -1 })
          end, "Previous diagnostic")

          if client and client.supports_method("textDocument/inlayHint", bufnr) then
            map("n", "<leader>ch", function()
              local enabled = vim.lsp.inlay_hint.is_enabled({ bufnr = bufnr })
              vim.lsp.inlay_hint.enable(not enabled, { bufnr = bufnr })
            end, "Toggle inlay hints")
          end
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
