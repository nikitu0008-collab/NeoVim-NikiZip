-- clang-format's own default when no .clang-format is found is LLVM with
-- 2-space indentation. Use a 4-space LLVM-based style instead, while still
-- letting a project's .clang-format win when one exists.
local clang_format_fallback = table.concat({
  "{BasedOnStyle: LLVM, IndentWidth: 4, TabWidth: 4, UseTab: Never,",
  " AccessModifierOffset: -4, BreakBeforeBraces: Attach,",
  " AllowShortIfStatementsOnASingleLine: Never, AllowShortFunctionsOnASingleLine: Empty,",
  " AllowShortLoopsOnASingleLine: false, PointerAlignment: Left, ColumnLimit: 120,",
  " SortIncludes: true}",
}, "")

local function has_clang_format_file(filename)
  if not filename or filename == "" then
    return false
  end
  local start = vim.fs.dirname(filename)
  return vim.fs.find(".clang-format", { path = start, upward = true })[1] ~= nil
end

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
          -- Respect a project's .clang-format; when there is none, pass an
          -- inline --style= (--fallback-style only accepts preset names).
          prepend_args = function(_, ctx)
            if has_clang_format_file(ctx.filename) then
              return {}
            end
            return { "--style=" .. clang_format_fallback }
          end,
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
