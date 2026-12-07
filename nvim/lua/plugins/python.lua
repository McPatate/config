return {
  {
    "mfussenegger/nvim-dap-python",
    ft = "python",
    dependencies = { "mfussenegger/nvim-dap" },
    config = function()
      require("dap-python").setup("debugpy-adapter")
      require("dap-python").test_runner = "pytest"
    end,
  },
}
