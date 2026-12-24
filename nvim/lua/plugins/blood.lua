-- Blood language support: filetype detection, Tree-sitter highlighting, and `blood lsp`.
-- See https://github.com/anomalyco/blood/blob/dev/editors/nvim/README.md

vim.filetype.add({
  extension = { blood = "blood" },
})

vim.api.nvim_create_autocmd("FileType", {
  pattern = "blood",
  callback = function()
    vim.bo.commentstring = "// %s"
  end,
})

-- nvim-treesitter (main branch) fires TSUpdate before installing/refreshing parsers.
vim.api.nvim_create_autocmd("User", {
  pattern = "TSUpdate",
  callback = function()
    require("nvim-treesitter.parsers").blood = {
      install_info = {
        url = "https://github.com/anomalyco/tree-sitter-blood",
        queries = "queries",
      },
    }
  end,
})

vim.lsp.config("blood", {
  cmd = { "blood", "lsp" },
  filetypes = { "blood" },
  root_dir = function(bufnr, on_dir)
    local name = vim.api.nvim_buf_get_name(bufnr)
    local root = vim.fs.root(name, "workspace.blood")
      or vim.fs.root(name, "package.blood")
      or vim.fs.root(name, ".git")
    if root then
      on_dir(root)
    end
  end,
})
vim.lsp.enable("blood")

return {
  { "anomalyco/blood", rtp = "editors/nvim" },
  {
    "nvim-treesitter/nvim-treesitter",
    opts = { ensure_installed = { "blood" } },
  },
}
