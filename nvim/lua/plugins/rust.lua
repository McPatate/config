return {
  {
    "mrcjkb/rustaceanvim",
    version = "^9",
    lazy = false, -- lazy-loads itself on rust files
    init = function()
      vim.g.rustaceanvim = {
        server = {
          on_attach = function(_, buf)
            vim.keymap.set("n", "<leader>cR", function()
              vim.cmd.RustLsp("codeAction")
            end, { buffer = buf, desc = "Code Action (Rust)" })
            vim.keymap.set("n", "<leader>dr", function()
              vim.cmd.RustLsp("debuggables")
            end, { buffer = buf, desc = "Rust Debuggables" })
          end,
          default_settings = {
            ["rust-analyzer"] = {
              cargo = { features = "all" },
              check = { command = "clippy", extraArgs = { "--no-deps" } },
              procMacro = {
                ignored = {
                  ["async-trait"] = { "async_trait" },
                  ["napi-derive"] = { "napi" },
                  ["async-recursion"] = { "async_recursion" },
                },
              },
            },
          },
        },
      }
    end,
  },
  {
    "Saecki/crates.nvim",
    event = "BufRead Cargo.toml",
    opts = {
      completion = { crates = { enabled = true } },
      lsp = { enabled = true, actions = true, completion = true, hover = true },
    },
  },
}
