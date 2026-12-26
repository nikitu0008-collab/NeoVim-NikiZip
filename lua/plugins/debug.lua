return {
  {
    "mfussenegger/nvim-dap",
    keys = {
      {
        "<F5>",
        function()
          require("dap").continue()
        end,
        desc = "Debug continue",
      },
      {
        "<F10>",
        function()
          require("dap").step_over()
        end,
        desc = "Debug step over",
      },
      {
        "<F11>",
        function()
          require("dap").step_into()
        end,
        desc = "Debug step into",
      },
      {
        "<leader>db",
        function()
          require("dap").toggle_breakpoint()
        end,
        desc = "Toggle breakpoint",
      },
      {
        "<leader>dt",
        function()
          require("dap").terminate()
        end,
        desc = "Terminate debug session",
      },
      {
        "<leader>dr",
        function()
          require("dap").repl.toggle()
        end,
        desc = "Toggle debug REPL",
      },
    },
    config = function()
      local dap = require("dap")
      local uv = vim.uv or vim.loop

      local function file_exists(path)
        return path and uv.fs_stat(path) ~= nil
      end

      local function is_executable(path)
        return file_exists(path) and vim.fn.executable(path) == 1
      end

      -- Nearest project root (starting from the current file's directory).
      local function workspace_root()
        local current = vim.api.nvim_buf_get_name(0)
        local start_dir = current ~= "" and vim.fs.dirname(current) or vim.fn.getcwd()
        local root_markers = {
          ".git",
          "compile_commands.json",
          "CMakeLists.txt",
          "Cargo.toml",
          "Makefile",
        }

        local found = vim.fs.find(root_markers, {
          path = start_dir,
          upward = true,
        })[1]

        local root = found and vim.fs.dirname(found) or ""
        return root ~= "" and root or vim.fn.getcwd()
      end

      local function binary_names(stem)
        if vim.fn.has("win32") == 1 then
          return { stem .. ".exe", stem }
        end

        return { stem }
      end

      -- Look for the executable next to the project's usual build outputs
      -- before asking for a path manually.
      local function pick_binary()
        local root = workspace_root()
        local current = vim.api.nvim_buf_get_name(0)
        local stem = vim.fn.fnamemodify(current, ":t:r")
        local dirs = {
          root,
          root .. "/build",
          root .. "/bin",
          root .. "/build/debug",
          root .. "/build/Debug",
          root .. "/out",
          root .. "/out/Debug",
          root .. "/out/Release",
        }

        for _, dir in ipairs(dirs) do
          for _, name in ipairs(binary_names(stem)) do
            local candidate = dir .. "/" .. name
            if is_executable(candidate) then
              vim.notify("DAP launching " .. candidate, vim.log.levels.INFO)
              return candidate
            end
          end
        end

        local picked = vim.fn.input("Path to executable: ", root .. "/", "file")
        if picked == "" then
          vim.notify("DAP launch cancelled: no executable selected", vim.log.levels.WARN)
          return nil
        end
        if not is_executable(picked) then
          vim.notify("DAP launch aborted: not executable: " .. picked, vim.log.levels.ERROR)
          return nil
        end
        return picked
      end

      local function split_args(input)
        local args = {}
        for arg in string.gmatch(input, "%S+") do
          table.insert(args, arg)
        end
        return args
      end

      local function prompt_args()
        return split_args(vim.fn.input("Program arguments: "))
      end

      -- C / C++: prefer lldb-dap (ships with LLVM), fall back to codelldb.
      local lldb_dap = vim.fn.exepath("lldb-dap")
      local codelldb = vim.fn.exepath("codelldb")

      if lldb_dap ~= "" then
        dap.adapters.lldb = {
          type = "executable",
          command = lldb_dap,
          name = "lldb",
        }
      elseif codelldb ~= "" then
        dap.adapters.lldb = {
          type = "server",
          port = "${port}",
          executable = {
            command = codelldb,
            args = { "--port", "${port}" },
          },
        }
      else
        vim.notify("No C/C++ DAP adapter found. Install `lldb-dap` or `codelldb`.", vim.log.levels.WARN)
      end

      local cpp_configurations = {
        {
          name = "Launch",
          type = "lldb",
          request = "launch",
          program = pick_binary,
          cwd = "${workspaceFolder}",
          stopOnEntry = false,
        },
        {
          name = "Launch with args",
          type = "lldb",
          request = "launch",
          program = pick_binary,
          args = prompt_args,
          cwd = "${workspaceFolder}",
          stopOnEntry = false,
        },
        {
          name = "Attach to process",
          type = "lldb",
          request = "attach",
          pid = require("dap.utils").pick_process,
          cwd = "${workspaceFolder}",
        },
      }

      dap.configurations.cpp = cpp_configurations
      dap.configurations.c = cpp_configurations

      -- C# (.NET)
      local netcoredbg = vim.fn.exepath("netcoredbg")
      if netcoredbg ~= "" then
        dap.adapters.coreclr = {
          type = "executable",
          command = netcoredbg,
          args = { "--interpreter=vscode" },
        }

        dap.configurations.cs = {
          {
            type = "coreclr",
            name = "Launch .NET",
            request = "launch",
            program = function()
              return vim.fn.input("Path to .dll: ", vim.fn.getcwd() .. "/bin/Debug/", "file")
            end,
          },
        }
      end
    end,
  },

  {
    "rcarriga/nvim-dap-ui",
    dependencies = {
      "mfussenegger/nvim-dap",
      "nvim-neotest/nvim-nio",
    },
    keys = {
      {
        "<leader>du",
        function()
          require("dapui").toggle()
        end,
        desc = "Toggle debug UI",
      },
    },
    config = function()
      local ok_nio = pcall(require, "nio")
      if not ok_nio then
        vim.notify("nvim-dap-ui disabled: failed to load nvim-nio", vim.log.levels.ERROR)
        return
      end

      local ok_dapui, dapui = pcall(require, "dapui")
      if not ok_dapui then
        vim.notify("nvim-dap-ui disabled: failed to load dap-ui", vim.log.levels.ERROR)
        return
      end

      dapui.setup({
        layouts = {
          {
            elements = {
              "scopes",
              "breakpoints",
              "stacks",
              "watches",
            },
            size = 40,
            position = "left",
          },
        },
        controls = { enabled = false },
      })

      local dap = require("dap")
      dap.listeners.after.event_initialized["dapui_config"] = function()
        dapui.open()
      end
      dap.listeners.before.event_terminated["dapui_config"] = function()
        dapui.close()
      end
      dap.listeners.before.event_exited["dapui_config"] = function()
        dapui.close()
      end
    end,
  },

  {
    "theHamsta/nvim-dap-virtual-text",
    dependencies = { "mfussenegger/nvim-dap" },
    config = function()
      require("nvim-dap-virtual-text").setup({
        enabled = true,
        highlight_changed_variables = true,
        show_stop_reason = true,
      })
    end,
  },
}
