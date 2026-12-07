local M = {}

---Git root of the current buffer, or the cwd outside a repository.
---@return string
function M.root()
  return vim.fs.root(0, ".git") or vim.uv.cwd()
end

return M
