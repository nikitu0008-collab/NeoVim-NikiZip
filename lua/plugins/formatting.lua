-- clang-format's own default when no .clang-format is found is LLVM with
-- 2-space indentation. Use the same 4-space style as Neovim instead, while
-- still letting a project's .clang-format win when one exists.
local clang_format_fallback = "{BasedOnStyle: LLVM, IndentWidth: 4, TabWidth: 4, UseTab: Never, ColumnLimit: 100}"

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
          prepend_args = function(_, ctx)
            if has_clang_format_file(ctx.filename) then
              return {}
            end
            return { "--style=" .. clang_format_fallback }
          end,
        },
      },
      format_on_save = {
        timeout_ms = 1500,
        lsp_format = "fallback",
      },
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
