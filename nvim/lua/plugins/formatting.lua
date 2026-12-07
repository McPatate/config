return {
  {
    "stevearc/conform.nvim",
    event = "BufWritePre",
    cmd = "ConformInfo",
    keys = {
      {
        "<leader>cf",
        function()
          require("conform").format()
        end,
        mode = { "n", "x" },
        desc = "Format",
      },
    },
    ---@module 'conform'
    ---@type conform.setupOpts
    opts = {
      default_format_opts = { lsp_format = "fallback", timeout_ms = 3000 },
      formatters_by_ft = {
        lua = { "stylua" },
        python = { "ruff_format" },
        sh = { "shfmt" },
      },
      format_on_save = function(buf)
        if vim.g.autoformat and vim.b[buf].autoformat ~= false then
          return {}
        end
      end,
    },
  },
}
