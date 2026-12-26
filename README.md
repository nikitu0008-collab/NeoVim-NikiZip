# NeoVim-NikiZip

A lightweight Neovim configuration focused on **C++, Rust, C# and backend / systems development**.

Clone the repository, start Neovim and get a practical development environment without
manually assembling an LSP, formatter, debugger and plugin stack.

## Highlights

- **C/C++**: `clangd`, `clang-format`, `clang-tidy`, CMake tools and DAP (`lldb-dap`,
  falling back to `codelldb`).
- **Rust**: `rustaceanvim`, `rust-analyzer`, `rustfmt`, Clippy and `rustaceanvim` DAP.
- **C#**: `csharp_ls`, `csharpier` and .NET debugging with `netcoredbg`.
- **Python**: `pyright` with automatic virtualenv detection (`.venv`, `venv`, `env`).
- **Completion**: `nvim-cmp` + `cmp-buffer` / `cmp-path` / LuaSnip with `lspkind` icons.
- **Formatting**: Conform with format-on-save (toggle with `<leader>cF`), a 4-space
  clang-format fallback and LSP fallback.
- **Linting**: `nvim-lint` (clang-tidy) on save.
- **Debugging**: `nvim-dap` with project-aware C/C++ launch configurations, DAP UI and virtual text.
- **Navigation**: Telescope, Neo-tree, Flash and Trouble, plus Telescope-backed LSP pickers.
- **Editing**: Comment.nvim, nvim-surround, nvim-autopairs, mini.move, todo-comments,
  nvim-colorizer, dressing, neo-scroll and smear-cursor.
- **UI**: Koda by default with a full theme manager, lualine, bufferline, indent-blankline,
  which-key, alpha-nvim dashboard, satellite scrollbar, snacks and presence.
- **Terminal & Git**: toggleterm (float, horizontal, Lazygit) and extended gitsigns actions.
- **Reproducible plugins** through `lazy-lock.json`.

## Requirements

- Neovim **0.12+** (the configuration uses the rewritten `nvim-treesitter` `main` branch)
- Git
- `ripgrep` for live grep (`rg` must be in `PATH`; Mason does not ship it)
- `cmake` for the CMake integration
- `tree-sitter` CLI **0.26.1+** and a C compiler (clang / gcc / MSVC) to build Tree-sitter parsers
- `curl` and `tar`
- Rust toolchain (`rustc`, `cargo`, `rustfmt`) for Rust
- .NET SDK (`dotnet`) for C#
- Python 3 (optional, for Python projects with `pyright`)
- A Nerd Font for icons, selected in your terminal profile (e.g. `JetBrainsMono NF`)

On Windows the prerequisites can be installed with:

```powershell
winget install --id LLVM.LLVM -e                 # clang (C/C++ + Tree-sitter parsers)
winget install --id Kitware.CMake -e             # cmake
winget install --id BurntSushi.ripgrep.MSVC -e   # ripgrep (rg)
cargo install tree-sitter-cli                    # tree-sitter CLI (not the npm package)
```

If `tree-sitter` is missing, the configuration skips parser installation and shows a warning;
`:checkhealth` lists everything that is missing.

Language servers, formatters and debug adapters (`clangd`, `clang-format`, `rust-analyzer`,
`csharp-ls`, `pyright`, `codelldb`, `netcoredbg`, ...) are installed through Mason on first launch.
The Rust toolchain, the .NET SDK and Python (if you work with Python) have to be installed
separately. For C/C++ debugging `lldb-dap` from LLVM takes priority when it is in `PATH`,
otherwise Mason's `codelldb` is used.

## Installation

### Linux / macOS

```bash
git clone https://github.com/nikitu0008-collab/NeoVim-NikiZip.git ~/.config/nvim
nvim
```

### Windows PowerShell

Neovim creates `%LOCALAPPDATA%\nvim` on the first start. If it already exists, move it away
first, otherwise `git clone` will refuse to clone into a non-empty directory.

```powershell
Move-Item "$env:LOCALAPPDATA\nvim" "$env:LOCALAPPDATA\nvim.bak" -ErrorAction SilentlyContinue
git clone https://github.com/nikitu0008-collab/NeoVim-NikiZip.git "$env:LOCALAPPDATA\nvim"
nvim
```

On first launch lazy.nvim installs the plugins and Mason installs the language servers,
formatters and debug adapters. That may take a few minutes.

## Main key mappings

`<leader>` is `Space`.

| Action | Key |
|---|---|
| Find files | `<leader>ff` |
| Live grep | `<leader>fg` |
| Grep word under cursor | `<leader>fw` |
| Buffers | `<leader>fb` |
| Recent files | `<leader>fo` |
| Help tags | `<leader>fh` |
| Resume last Telescope search | `<leader>fr` |
| Document symbols (Telescope) | `<leader>fs` |
| Workspace symbols (Telescope) | `<leader>fS` |
| Buffer diagnostics (Telescope) | `<leader>fd` |
| File explorer | `<leader>e` |
| Reveal current file | `<leader>er` |
| Next/previous buffer | `<S-l>` / `<S-h>` |
| Save file | `<leader>w` |
| Format buffer | `<leader>cf` |
| Toggle format on save | `<leader>cF` |
| Code action | `<leader>ca` |
| Rename symbol | `<leader>cr` |
| Line diagnostics | `<leader>cd` |
| LSP document/workspace symbols | `<leader>cs` / `<leader>cS` |
| Toggle inlay hints | `<leader>ch` |
| Go to definition/declaration/impl/type | `gd` / `gD` / `gI` / `gy` |
| Toggle diagnostics | `<leader>xx` |
| Buffer diagnostics | `<leader>xX` |
| Terminal (float) | `<leader>tt` |
| Terminal (horizontal) | `<leader>th` |
| Lazygit terminal | `<leader>tg` |
| Gitsigns stage/reset buffer | `<leader>gS` / `<leader>gR` |
| Gitsigns blame / toggle blame | `<leader>gb` / `<leader>gB` |
| Gitsigns diff current file | `<leader>gd` |
| Toggle breakpoint | `<leader>db` |
| Terminate debug session | `<leader>dt` |
| Toggle debug REPL | `<leader>dr` |
| Toggle debug UI | `<leader>du` |
| Continue debugging | `F5` |
| Step over | `F10` |
| Step into | `F11` |
| CMake generate | `<leader>mg` |
| CMake build | `<leader>mb` |
| CMake run | `<leader>mr` |
| CMake tests | `<leader>mt` |
| Theme picker | `<leader>tp` (or `:Tp` / `:ThemePicker`) |
| Set theme | `:Theme <name>` |
| Next / previous theme | `:ThemeNext` / `:ThemePrev` |
| Toggle comment | `gcc` / `gbc` / `<leader>/` |
| Todo list | `<leader>st` |

## Project structure

```text
.
├── init.lua
├── lazy-lock.json
└── lua/
    ├── config/
    │   ├── autocmds.lua
    │   ├── colorschemes.lua
    │   ├── diagnostics.lua
    │   ├── health.lua
    │   ├── keymaps.lua
    │   ├── koda.lua
    │   ├── options.lua
    │   └── theme.lua
    └── plugins/
        ├── bufferline.lua
        ├── colorscheme.lua
        ├── completion.lua
        ├── debug.lua
        ├── editor.lua
        ├── formatting.lua
        ├── git.lua
        ├── lsp.lua
        ├── navigation.lua
        ├── neoscroll.lua
        ├── project.lua
        ├── rust.lua
        ├── smear-cursor.lua
        ├── treesitter.lua
        └── ui.lua
```

## Health check

```vim
:checkhealth
```

The configuration also provides:

```vim
:lua require("config.health").check()
```

## Notes

- C/C++ IntelliSense and clang-tidy need `compile_commands.json`. CMake tools copies it to
  the project root after `CMakeGenerate` (`cmake_compile_commands_options` in
  `lua/plugins/project.lua`).
- C/C++ files are formatted with `clang-format` on save. A project's own `.clang-format` is
  respected; when there is none, Conform passes a 4-space LLVM-based fallback (`IndentWidth: 4`,
  `TabWidth: 4`, `UseTab: Never`, `ColumnLimit: 120`, ...) instead of clang-format's 2-space default.
- `s` / `S` are remapped by Flash. Use `cl` / `cc` if you need the default substitute behaviour.
- Format-on-save runs for configured formatters (`c`, `cpp`, `rust`, `lua`, `cs`) and can be
  toggled with `<leader>cF`.
- Themes are loaded lazily and the selection is persisted in `stdpath("state")/theme.txt`.
  Koda is the default; `:Theme` opens the picker, and `:Theme <name>` sets a theme directly
  (see `lua/config/colorschemes.lua` for the full list, including Catppuccin and Yorumi).
- C/C++ DAP configurations (`Launch`, `Launch with args`, `Attach to process`) look for the
  executable next to the project root and in `build/`, `bin/`, `build/debug/`, `build/Debug/`,
  `out/`, `out/Debug/`, `out/Release/` (with `.exe` on Windows) before asking for a path.
- Python LSP (`pyright`) looks for `.venv`, `venv` or `env` in the project root and for
  `VIRTUAL_ENV` before falling back to `python3`/`python`.
- `.h` files are treated as `c` and `.hpp` files as `cpp`. Folding uses `#pragma region` /
  `#pragma endregion` markers.
- Buffer cycling uses `<S-h>` / `<S-l>` to keep `<Tab>` / `<C-i>` available for jumplist
  navigation; bufferline follows the same buffer order.

## License

MIT
