# Changelog

## 2.2.0 - 2026-12-26

### Added

- Theme manager ported from SalarAlo's configuration: lazily loaded colorscheme
  collections (Koda, TokyoNight, Catppuccin, Kanagawa, Rose Pine, Gruvbox, Nord,
  OneDark, Nightfox, Everforest, Sonokai, Edge, Material, Dracula, GitHub,
  Oxocarbon, Base16, plain and Yorumi; 57 colorschemes in total), persisted
  selection in `stdpath("state")/theme.txt`, Koda as the default theme,
  `:Theme [name]`, `:ThemeNext` and `:ThemePrev` while keeping `<leader>tp`,
  `:Tp` and `:ThemePicker` working.
- `alpha-nvim` dashboard with the SalarAlo art and menu (new file, find file,
  live grep, file explorer, recent files, quit).
- `bufferline.nvim` using the native `:bnext` / `:bprevious` buffer order and
  syncing its highlights on `ColorScheme`.
- `lspkind.nvim` icons for `nvim-cmp` completion items.
- Editor plugins: `nvim-surround`, `mini.move`, `nvim-colorizer.lua`,
  `dressing.nvim` and `satellite.nvim`.
- Optional integrations: `snacks.nvim`, `presence.nvim` and `pyright` with
  automatic virtualenv detection (`.venv`, `venv`, `env`, Windows
  `Scripts/python.exe` and `VIRTUAL_ENV`).
- Improved C/C++ DAP setup: `lldb-dap` preferred with `codelldb` fallback,
  project root detection, executable auto-discovery in `build/`, `bin/`,
  `build/Debug/`, `out/` (plus `.exe` on Windows), and `Launch`,
  `Launch with args` and `Attach to process` configurations.
- Editor options: `copyindent`, `preserveindent`, `backspace = "indent,eol,start"`,
  marker folding on `#pragma region` / `#pragma endregion`, explicit `.h`/`.hpp`
  filetype mapping, and safe defaults (`confirm`, `splitkeep`, `inccommand`,
  `pumheight`, smarter `grepprg` when `rg` is available).
- `init.lua` rotates `lsp.log` when it exceeds 10 MB and logs LSP errors only.

### Changed

- `lualine` now uses `theme = "auto"`, shows the git branch, diagnostics, lazy
  update counter and encoding/fileformat/filetype, and refreshes on `ColorScheme`.
- `catppuccin` is a lazily loaded colorscheme instead of forcing a hardcoded theme.
- `lazy.nvim` luarocks support is disabled: it tried to bootstrap `hererocks`
  for plugins that ship a rockspec (e.g. `oxocarbon.nvim`) on machines without
  a working Python, causing a "Too many rounds of missing plugins" error on start.

### Fixed

- C/C++ formatting on save now falls back to a 4-space LLVM-based `clang-format`
  style (`IndentWidth: 4`, `TabWidth: 4`, `UseTab: Never`, `ColumnLimit: 120`, ...)
  when a project has no `.clang-format`, instead of clang-format's 2-space
  default. A project's `.clang-format` still takes precedence: Conform passes an
  inline `--style=` only when no `.clang-format` is found upward from the file.
- UI glyphs (`listchars`, indent guides, alpha dashboard) use proper UTF-8
  characters.

### Removed

- `dashboard-nvim` and `theme-picker.nvim` (replaced by `alpha-nvim` and the
  new theme system).

## 2.1.0 - 2026-05-13

### Fixed

- Fixed broken UTF-8 UI characters in options/UI and cleaned README encoding artifacts.
- Replaced deprecated `vim.highlight.on_yank` with `vim.hl.on_yank`.
- Removed the `<Tab>` buffer mapping conflict so `<Tab>`/`<C-i>` jumplist navigation works again.
- `BufReadPost` last-cursor restore now skips special buffers (help/commit/rebase).
- Lualine now follows the active colorscheme (`theme = "auto"`).

### Added

- Navigation/editing: `nvim-surround`, buffer cycling on `<S-h>`/`<S-l>`.
- Git: extra gitsigns actions (stage/reset buffer, blame line, toggle line blame, diff).
- LSP UX: Telescope-backed definitions/references/implementations/type definitions, symbols, inlay-hint toggle.
- Terminal: dedicated float/horizontal toggles and a Lazygit terminal (`<leader>tg`).
- Formatting: format-on-save toggle (`<leader>cF`) and a built-in clang-format fallback style (4 spaces) so C/C++ formatting works without a project `.clang-format`.

### Changed

- Added safe editor defaults (`confirm`, `splitkeep`, `inccommand`, `pumheight`, smarter `grepprg` when `rg` is available).
- Telescope defaults tuned (smart path display, layout, hidden live-grep args, resume/symbols/diagnostics pickers).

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
