-- The Visual Studio generator does not write compile_commands.json, which
-- clangd and clang-tidy need. When the MSYS2/MinGW toolchain is available,
-- prefer MinGW Makefiles; other setups keep CMake's default generator.
local generate_options = { "-DCMAKE_EXPORT_COMPILE_COMMANDS=1" }
if vim.fn.has("win32") == 1 and vim.fn.executable("g++") == 1 and vim.fn.executable("mingw32-make") == 1 then
  vim.list_extend(generate_options, { "-G", "MinGW Makefiles" })
end

return {
  {
    "akinsho/toggleterm.nvim",
    version = "*",
    keys = {
      { "<leader>tt", "<cmd>ToggleTerm direction=float<CR>", desc = "Toggle terminal (float)" },
      { "<leader>th", "<cmd>ToggleTerm direction=horizontal size=15<CR>", desc = "Toggle terminal (horizontal)" },
      {
        "<leader>tg",
        function()
          _G.NikizipToggleLazyGit()
        end,
        desc = "Toggle Lazygit",
      },
    },
    opts = {
      direction = "float",
      float_opts = { border = "rounded" },
      size = function(term)
        if term.direction == "horizontal" then
          return 15
        elseif term.direction == "vertical" then
          return math.floor(vim.o.columns * 0.4)
        end
      end,
      persist_size = true,
      shade_terminals = false,
    },
    config = function(_, opts)
      require("toggleterm").setup(opts)

      local Terminal = require("toggleterm.terminal").Terminal
      local lazygit = Terminal:new({
        cmd = "lazygit",
        hidden = true,
        direction = "float",
        float_opts = { border = "rounded" },
        on_open = function(term)
          vim.keymap.set("t", "<esc>", "<esc>", { buffer = term.bufnr, silent = true })
        end,
      })

      function _G.NikizipToggleLazyGit()
        if vim.fn.executable("lazygit") ~= 1 then
          vim.notify("lazygit is not installed or not in PATH", vim.log.levels.WARN)
          return
        end
        lazygit:toggle()
      end

      vim.api.nvim_create_autocmd("TermOpen", {
        group = vim.api.nvim_create_augroup("NikiZipTerminal", { clear = true }),
        pattern = "term://*",
        callback = function(args)
          local map = function(lhs, rhs, desc)
            vim.keymap.set("t", lhs, rhs, { buffer = args.buf, desc = desc })
          end
          map("<Esc><Esc>", [[<C-\><C-n>]], "Exit terminal mode")
          map("<C-h>", [[<Cmd>wincmd h<CR>]], "Focus left window")
          map("<C-j>", [[<Cmd>wincmd j<CR>]], "Focus lower window")
          map("<C-k>", [[<Cmd>wincmd k<CR>]], "Focus upper window")
          map("<C-l>", [[<Cmd>wincmd l<CR>]], "Focus right window")
        end,
      })
    end,
  },

  {
    "Civitasv/cmake-tools.nvim",
    dependencies = { "nvim-lua/plenary.nvim" },
    -- Load the plugin lazily when its Ex commands are used, not only when a
    -- keymap fires. Without `cmd`, `:CMakeBuild` and friends are unknown until
    -- the plugin is loaded for the first time.
    cmd = {
      "CMakeGenerate",
      "CMakeClean",
      "CMakeBuild",
      "CMakeQuickBuild",
      "CMakeInstall",
      "CMakeRun",
      "CMakeQuickRun",
      "CMakeRunCurrentFile",
      "CMakeBuildCurrentFile",
      "CMakeRunTest",
      "CMakeLaunchArgs",
      "CMakeOpenCache",
      "CMakeStopExecutor",
      "CMakeStopRunner",
      "CMakeOpenExecutor",
      "CMakeOpenRunner",
      "CMakeCloseExecutor",
      "CMakeCloseRunner",
      "CMakeSelectBuildType",
      "CMakeSelectKit",
      "CMakeSelectCwd",
      "CMakeSelectBuildDir",
      "CMakeSelectBuildTarget",
      "CMakeSelectLaunchTarget",
      "CMakeSettings",
      "CMakeTargetSettings",
    },
    keys = {
      { "<leader>mb", "<cmd>CMakeBuild<CR>", desc = "CMake build" },
      { "<leader>mr", "<cmd>CMakeRun<CR>", desc = "CMake run" },
      { "<leader>mt", "<cmd>CMakeRunTest<CR>", desc = "CMake tests" },
      { "<leader>mg", "<cmd>CMakeGenerate<CR>", desc = "CMake generate" },
    },
    opts = {
      cmake_command = "cmake",
      ctest_command = "ctest",
      cmake_generate_options = generate_options,
      cmake_build_directory = "out/${variant:buildType}",
      -- Put compile_commands.json next to the sources so clangd and
      -- clang-tidy work without extra flags. Resolve the directory lazily so
      -- `:cd` after startup still copies the file into the right project.
      cmake_compile_commands_options = {
        action = "copy",
        target = function()
          return vim.fn.getcwd()
        end,
      },
    },
  },
}
