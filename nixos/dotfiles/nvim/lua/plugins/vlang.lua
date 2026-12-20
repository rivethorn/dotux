return {
  -- 1. Keep Tree-sitter active for fast, native code highlighting
  {
    "nvim-treesitter/nvim-treesitter",
    opts = function(_, opts)
      if type(opts.ensure_installed) == "table" then
        vim.list_extend(opts.ensure_installed, { "v" })
      end
    end,
  },

  -- 2. Bind your system-wide VLS installation to Neovim
  {
    "neovim/nvim-lspconfig",
    opts = {
      servers = {
        -- Enable the VLS language server
        vls = {
          -- Explicitly target the system binary 'vls'
          mason = false,
          cmd = { "vls" },
          filetypes = { "v", "vlang" },
        },
      },
    },
  },
}
