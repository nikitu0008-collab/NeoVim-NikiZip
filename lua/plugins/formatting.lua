return {
  {
    "stevearc/conform.nvim",
    event = { "BufWritePre" },
    cmd = { "ConformInfo" },
    keys = {
      {
        "<leader>cf",
        function()
          require("conform").format({ async = true, lsp_format = "fallback" })
        end,
        desc = "Format buffer",
      },
      {
        "<leader>cF",
        function()
          vim.g.disable_autoformat = not vim.g.disable_autoformat
          local state = vim.g.disable_autoformat and "disabled" or "enabled"
          vim.notify("Format on save " .. state)
        end,
        desc = "Toggle format on save",
      },
    },
    opts = {
      formatters_by_ft = {
        c = { "clang-format" },
        cpp = { "clang-format" },
        rust = { "rustfmt" },
        lua = { "stylua" },
        cs = { "csharpier" },
      },
      formatters = {
        ["clang-format"] = {
          -- Use project .clang-format when present; otherwise apply a sane 4-space default.
          prepend_args = {
            "--fallback-style={BasedOnStyle: LLVM, IndentWidth: 4, TabWidth: 4, UseTab: Never, AccessModifierOffset: -4, BreakBeforeBraces: Attach, AllowShortIfStatementsOnASingleLine: Never, AllowShortFunctionsOnASingleLine: Empty, AllowShortLoopsOnASingleLine: false, PointerAlignment: Left, ColumnLimit: 120, SortIncludes: true}",
          },
        },
      },
      format_on_save = function()
        if vim.g.disable_autoformat or vim.b.disable_autoformat then
          return
        end
        return { timeout_ms = 1500, lsp_format = "fallback" }
      end,
    },
  },

  {
    "mfussenegger/nvim-lint",
    event = { "BufReadPost", "BufNewFile" },
    config = function()
      local lint = require("lint")

      lint.linters_by_ft = {
        c = { "clangtidy" },
        cpp = { "clangtidy" },
      }

      local group = vim.api.nvim_create_augroup("NikiZipLint", { clear = true })

      -- clang-tidy is slow, so lint on save only.
      vim.api.nvim_create_autocmd("BufWritePost", {
        group = group,
        callback = function()
          lint.try_lint()
        end,
      })
    end,
  },
}
