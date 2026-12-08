# 🚀 NeoVim-NikiZip

A lightweight Neovim configuration focused on **C++, Rust, C# and backend / systems development**.

Clone the repository, start Neovim and get a practical development environment without
manually assembling an LSP, formatter, debugger and plugin stack.

## Highlights

- **C/C++**: `clangd`, `clang-format`, `clang-tidy`, CMake tools and DAP (`codelldb`).
- **Rust**: `rustaceanvim`, `rust-analyzer`, `rustfmt`, Clippy and `rustaceanvim` DAP.
- **C#**: `csharp_ls`, `csharpier` and .NET debugging with `netcoredbg`.
- **Completion**: `nvim-cmp` + `cmp-buffer` / `cmp-path` / LuaSnip.
- **Formatting**: Conform with format-on-save and LSP fallback.
- **Linting**: `nvim-lint` (clang-tidy) on save.
- **Debugging**: `nvim-dap`, DAP UI and virtual text.
- **Navigation**: Telescope, Neo-tree, Flash and Trouble.
- **Editing**: Comment.nvim, nvim-autopairs, todo-comments, neo-scroll and smear-cursor.
- **UI**: Catppuccin, lualine, indent-blankline, which-key, dashboard and a theme picker.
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
- A Nerd Font for icons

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
`csharp-ls`, `codelldb`, `netcoredbg`, ...) are installed through Mason on first launch.
The Rust toolchain and the .NET SDK have to be installed separately.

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
| File explorer | `<leader>e` |
| Reveal current file | `<leader>er` |
| Format buffer | `<leader>cf` |
| Code action | `<leader>ca` |
| Rename symbol | `<leader>cr` |
| Line diagnostics | `<leader>cd` |
| Toggle diagnostics | `<leader>xx` |
| Buffer diagnostics | `<leader>xX` |
| Toggle terminal | `<leader>tt` |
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
| Theme picker | `<leader>tp` (or `:Tp`) |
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
    │   ├── diagnostics.lua
    │   ├── health.lua
    │   ├── keymaps.lua
    │   └── options.lua
    └── plugins/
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
        ├── theme-picker.lua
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
- `s` / `S` are remapped by Flash. Use `cl` / `cc` if you need the default substitute behaviour.
- Format-on-save only runs for filetypes with a configured formatter
  (`c`, `cpp`, `rust`, `lua`, `cs`).

## License

MIT
