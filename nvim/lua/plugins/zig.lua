---Builds with `:make` and returns the executable found in zig-out/bin.
local function program()
  vim.cmd("make")
  local bin = vim.fn.systemlist({ "fd", ".", "-t", "x", "zig-out/bin/" })[1]
  if vim.v.shell_error == 0 and bin then
    return vim.fn.getcwd() .. "/" .. bin
  end
  return vim.fn.input("Path to executable: ", vim.fn.getcwd() .. "/", "file")
end

local function ask_args(prompt)
  local argv = vim.split(vim.fn.input(prompt), "%s+", { trimempty = true })
  vim.g.zig_dap_argv = argv
  return argv
end

return {
  {
    "mfussenegger/nvim-dap",
    opts = function()
      require("dap").configurations.zig = {
        {
          type = "codelldb",
          request = "launch",
          name = "Run Zig program",
          program = program,
          args = function()
            return vim.g.zig_dap_argv or ask_args("Arguments: ")
          end,
          cwd = "${workspaceFolder}",
          stopOnEntry = false,
        },
        {
          type = "codelldb",
          request = "launch",
          name = "Run Zig program (new args)",
          program = program,
          args = function()
            return ask_args("New Arguments: ")
          end,
          cwd = "${workspaceFolder}",
          stopOnEntry = false,
        },
        {
          type = "codelldb",
          request = "attach",
          name = "Attach to process",
          pid = require("dap.utils").pick_process,
          cwd = "${workspaceFolder}",
        },
      }
    end,
  },
}
