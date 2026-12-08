local M = {}

local function check_executable(name)
  if vim.fn.executable(name) == 1 then
    vim.health.ok(name .. " is available")
  else
    vim.health.warn(name .. " is not available in PATH")
  end
end

function M.check()
  vim.health.start("NeoVim-NikiZip")

  local version = vim.version()
  vim.health.info(("Neovim version: %d.%d.%d"):format(version.major, version.minor, version.patch))

  for _, name in ipairs({
    "git",
    "rg",
    "cmake",
    "tree-sitter",
    "clangd",
    "clang-format",
    "clang-tidy",
    "rustc",
    "cargo",
    "dotnet",
  }) do
    check_executable(name)
  end

  -- Tree-sitter parsers are compiled, so a C compiler must be reachable.
  local compilers = { "cc", "gcc", "clang", "clang-cl", "cl" }
  local has_compiler = false
  for _, compiler in ipairs(compilers) do
    if vim.fn.executable(compiler) == 1 then
      has_compiler = true
      break
    end
  end
  if has_compiler then
    vim.health.ok("C compiler is available")
  else
    vim.health.warn("No C compiler found (needed to build Tree-sitter parsers)")
  end

  if vim.fn.has("win32") == 1 then
    vim.health.info("Windows detected")
  elseif vim.fn.executable("xclip") == 0 and vim.fn.executable("wl-copy") == 0 then
    vim.health.warn("No clipboard provider found (install xclip or wl-clipboard for unnamedplus)")
  end

  local mason_dir = vim.fn.stdpath("data") .. "/mason"
  if vim.fn.isdirectory(mason_dir) == 1 then
    vim.health.ok("Mason directory: " .. mason_dir)
  else
    vim.health.info("Mason has not been initialised yet")
  end
end

return M
