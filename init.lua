-- NeoVim-NikiZip entry point
vim.loader.enable()

local uv = vim.uv or vim.loop

-- Keep the LSP log from growing without bound: truncate it when it gets too big
-- and only log errors.
local lsp_log = vim.lsp.log.get_filename()
local max_lsp_log_size = 10 * 1024 * 1024
local lsp_log_stat = uv.fs_stat(lsp_log)
if lsp_log_stat and lsp_log_stat.size > max_lsp_log_size then
  local fd = uv.fs_open(lsp_log, "w", 420)
  if fd then
    uv.fs_close(fd)
  end
end
vim.lsp.log.set_level(vim.log.levels.ERROR)

local lazypath = vim.fn.stdpath("data") .. "/lazy/lazy.nvim"

if not uv.fs_stat(lazypath) then
  local output = vim.fn.system({
    "git",
    "clone",
    "--filter=blob:none",
    "https://github.com/folke/lazy.nvim.git",
    "--branch=stable",
    lazypath,
  })

  if vim.v.shell_error ~= 0 then
    error("Failed to clone lazy.nvim:\n" .. output)
  end
end

vim.opt.rtp:prepend(lazypath)

require("config.options")
require("config.keymaps")
require("config.autocmds")
require("config.diagnostics")

require("lazy").setup({
  spec = {
    { import = "plugins" },
  },
  install = {
    colorscheme = { "catppuccin" },
  },
  checker = {
    enabled = true,
    notify = false,
  },
  change_detection = {
    notify = false,
  },
  -- Luarocks builds are not used by this configuration. Disabling them avoids
  -- lazy.nvim trying to bootstrap hererocks for plugins that ship a rockspec
  -- (for example some colorschemes) on machines without a working Python.
  rocks = {
    enabled = false,
  },
})

-- Apply the persisted (or default) theme once lazy.nvim knows about the
-- colorscheme plugins.
require("config.theme").setup()
