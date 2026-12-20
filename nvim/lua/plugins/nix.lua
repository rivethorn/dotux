return {
  -- Syntax Highlighting (Tree-sitter)
  {
    "nvim-treesitter/nvim-treesitter",
    opts = function(_, opts)
      opts.ensure_installed = opts.ensure_installed or {}
      table.insert(opts.ensure_installed, "nix") -- If parser is available in nvim-treesitter
    end,
  },

  -- LSP: ols
  {
    "neovim/nvim-lspconfig",
    opts = {
      servers = {
        nix = {
          mason = false, -- Uncomment if you built ols yourself and don't want Mason shim issues
          cmd = { "nixd" }, -- if needed
          filetypes = { "nix" },
          root_markers = { "flake.nix", "default.nix", ".git" },
        },
      },
    },
  },

  -- Formatting with conform.nvim (LazyVim already includes it)
  {
    "stevearc/conform.nvim",
    opts = {
      formatters_by_ft = {
        nix = { "alejandra" },
      },
      formatters = {
        alejandra = {
          command = "alejandra",
          stdin = true,
        },
      },
    },
  },
}
