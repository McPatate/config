-- Local checkout only: the spec is skipped on machines that do not have it.
local dir = vim.iter({ "~/Documents/work/dev/dev.nvim", "~/dev/dev.nvim" }):map(vim.fn.expand):find(function(path)
  return vim.uv.fs_stat(path) ~= nil
end)

if not dir then
  return {}
end

return {
  {
    dir = dir,
    name = "dev.nvim",
    main = "dev",
    lazy = false,
    opts = {},
  },
}
