return {
  {
    "williamboman/mason.nvim",
    opts = {
      ensure_installed = {
        "codelldb",
        "debugpy",
        "pyright",
        "ruff",
        "rust-analyzer",
        "terraform-ls",
        "typescript-language-server",
      },
    },
    version = "^1.0.0",
  },
  { "mason-org/mason-lspconfig.nvim", version = "^1.0.0" },
}
