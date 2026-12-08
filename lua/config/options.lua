local opt = vim.opt
local fn = vim.fn

-- Line numbers
opt.number = true
opt.relativenumber = true

-- Indentation
opt.tabstop = 4
opt.softtabstop = 4
opt.shiftwidth = 4
opt.expandtab = true
opt.autoindent = true
opt.smartindent = true

-- Windows
opt.wrap = false
opt.scrolloff = 8
opt.sidescrolloff = 8
opt.splitright = true
opt.splitbelow = true

-- GUI font (used by GUIs such as Neovide / nvim-qt)
opt.guifont = "JetBrainsMono Nerd Font Mono:h13:w500"

-- Appearance
opt.termguicolors = true
opt.cursorline = true
opt.signcolumn = "yes"
opt.fillchars = { eob = " " }
opt.list = true
opt.listchars = { tab = "» ", trail = "·" }

-- Search
opt.ignorecase = true
opt.smartcase = true
opt.incsearch = true
opt.hlsearch = true

-- Editing
opt.clipboard = "unnamedplus"
opt.mouse = "a"
opt.undofile = true
opt.updatetime = 250
opt.timeoutlen = 300
opt.completeopt = "menu,menuone,noselect"
opt.synmaxcol = 512

-- Keep undo/backup/swap files out of the project tree
local state = fn.stdpath("state")
for _, name in ipairs({ "undo", "backup", "swap" }) do
  local dir = state .. "/" .. name
  if fn.isdirectory(dir) == 0 then
    fn.mkdir(dir, "p")
  end
end
opt.undodir = state .. "/undo"
opt.backupdir = state .. "/backup"
opt.directory = state .. "/swap"

-- Add global .NET tools to PATH without duplicating entries
local dotnet_tools = fn.expand("~/.dotnet/tools")
if fn.isdirectory(dotnet_tools) == 1 then
  local sep = fn.has("win32") == 1 and ";" or ":"
  local path = vim.env.PATH or ""
  if not path:find(dotnet_tools, 1, true) then
    vim.env.PATH = path .. sep .. dotnet_tools
  end
end

-- Winbar with a file icon and the file name
function _G.custom_winbar()
  -- Do not show a winbar in terminals, quickfix lists, telescope prompts, ...
  if vim.bo.buftype ~= "" then
    return ""
  end

  local ok, devicons = pcall(require, "nvim-web-devicons")
  local filename = fn.expand("%:t")
  if filename == "" then
    filename = "[No Name]"
  end

  local icon = ""
  if ok then
    icon = devicons.get_icon(filename, fn.expand("%:e"), { default = "" }) or ""
  end

  -- `%` is special in statuslines and has to be escaped.
  filename = filename:gsub("%%", "%%%%")
  return string.format("%s %s", icon, filename)
end

opt.winbar = "%{%v:lua.custom_winbar()%}"
