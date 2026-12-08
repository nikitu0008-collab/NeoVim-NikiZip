-- nvim-treesitter (main branch, Neovim 0.12+).
-- The plugin only installs parsers and ships queries; highlighting is a
-- built-in Neovim feature that has to be started explicitly.
return {
  {
    "nvim-treesitter/nvim-treesitter",
    lazy = false,
    build = ":TSUpdate",
    config = function()
      local parsers = {
        "c",
        "cpp",
        "c_sharp",
        "rust",
        "lua",
        "vim",
        "vimdoc",
        "json",
        "markdown",
        "markdown_inline",
        "python",
        "bash",
        "cmake",
      }

      -- The main branch builds parsers with the `tree-sitter` CLI.
      if vim.fn.executable("tree-sitter") == 1 then
        require("nvim-treesitter").install(parsers)
      else
        vim.notify_once(
          "nvim-treesitter: `tree-sitter` CLI not found, parsers are not installed. See :checkhealth",
          vim.log.levels.WARN
        )
      end

      vim.api.nvim_create_autocmd("FileType", {
        group = vim.api.nvim_create_augroup("NikiZipTreesitter", { clear = true }),
        callback = function()
          -- Errors here only mean "no parser for this filetype".
          pcall(vim.treesitter.start)
        end,
      })
    end,
  },
}
