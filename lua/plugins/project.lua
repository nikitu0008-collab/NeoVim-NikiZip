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
      { "<leader>tt", "<cmd>ToggleTerm<CR>", desc = "Toggle terminal" },
    },
    opts = {
      direction = "float",
      float_opts = { border = "rounded" },
    },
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
