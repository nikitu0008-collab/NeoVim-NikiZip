# Changelog

## 2.0.0 - 2026-12-08

### Fixed

- Repository root is now the Neovim config root, so the documented
  `git clone ... ~/.config/nvim` installation works.
- `nvim-treesitter`: migrated to the `main` branch API (Neovim 0.12): parsers are installed
  with `require("nvim-treesitter").install()` and highlighting is started from a
  `FileType` autocommand.
- `nvim-cmp`: added the missing `cmp-buffer` and `cmp-path` sources, plus `<Tab>`/`<S-Tab>`
  mappings for completion and LuaSnip jumps.
- Conform: use `clang-format` instead of the deprecated `clang_format` name and removed the
  broken `args = { "-style=file", "-i" }` override that prevented C/C++ formatting.
- Removed the obsolete `automatic_installation` option (mason-lspconfig v2).
- Rust: `rustaceanvim` updated to `^9`, removed the duplicate rust-analyzer installation and
  the conflicting codelldb Rust DAP configuration.
- Removed duplicated plugin specs that came from two merged configurations
  (cmp/completion, conform/formatting, lsp/lspconfig, telescope/navigation, ...).
- Debug UI now opens/closes automatically through `dap.listeners`.
- Linting runs on save only, and clang-tidy gets a compilation database from the project root.

### Added

- `Comment.nvim`, `lua_ls` for editing the config, `neoscroll`, `theme-picker`, a todo list
  keymap and additional Telescope mappings. Icons use `nvim-web-devicons` everywhere.
- C# formatting (`csharpier`) and .NET debugging (`netcoredbg`).
- `.stylua.toml`, `.gitignore`, extended health check and a stricter CI workflow.

### Removed

- Stale `nvim/` subdirectory and the old flat `lua/options.lua`, `lua/keymaps.lua` and
  duplicate plugin files.
- `BufWritePost` debug notification noise.
