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
opt.copyindent = true
opt.preserveindent = true
opt.backspace = "indent,eol,start"

-- Windows
opt.wrap = false
opt.scrolloff = 8
opt.sidescrolloff = 8
opt.splitright = true
opt.splitbelow = true

-- Folds (C/C++ region markers)
opt.foldmethod = "marker"
opt.foldmarker = "#pragma region,#pragma endregion"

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
opt.inccommand = "split"
if vim.fn.executable("rg") == 1 then
  opt.grepprg = "rg --vimgrep --smart-case --hidden --glob=!.git/"
  opt.grepformat = "%f:%l:%c:%m"
end

-- Editing
opt.clipboard = "unnamedplus"
opt.mouse = "a"
opt.undofile = true
opt.updatetime = 250
opt.timeoutlen = 300
opt.confirm = true
opt.splitkeep = "screen"
opt.pumheight = 10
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

-- Make CMake discoverable even if Neovim inherited a stale PATH (for example
-- right after installing CMake via winget, or when started from a launcher).
if fn.has("win32") == 1 and fn.executable("cmake") ~= 1 then
  local cmake_dirs = {
    "C:\\Program Files\\CMake\\bin",
    fn.expand("$LOCALAPPDATA") .. "\\Programs\\CMake\\bin",
    "C:\\msys64\\ucrt64\\bin",
    "C:\\msys64\\mingw64\\bin",
    "C:\\msys64\\usr\\bin",
  }

  -- Also fall back to the CMake bundled with Visual Studio.
  local vs_pattern = "C:\\Program Files\\Microsoft Visual Studio\\*\\*\\Common7\\IDE"
    .. "\\CommonExtensions\\Microsoft\\CMake\\CMake\\bin"
  for _, dir in ipairs(fn.glob(vs_pattern, false, true)) do
    table.insert(cmake_dirs, dir)
  end

  for _, dir in ipairs(cmake_dirs) do
    if fn.filereadable(dir .. "\\cmake.exe") == 1 then
      vim.env.PATH = dir .. ";" .. (vim.env.PATH or "")
      break
    end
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

-- Treat C/C++ headers explicitly (clangd and the C/C++ parsers handle both).
vim.filetype.add({
  extension = {
    h = "c",
    hpp = "cpp",
  },
})
