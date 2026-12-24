return {
  -- Local oline plugin: Zed-style Odin inlay hints.
  -- It asks OLS for the hints (the same source Zed uses) but renders them
  -- itself. Kept as a local directory so edits take effect without reinstalling.
  {
    dir = vim.fn.expand("~/work/oline"),
    ft = "odin",
    config = function()
      require("oline").setup()
    end,
  },

  -- Syntax Highlighting (Tree-sitter)
  {
    "nvim-treesitter/nvim-treesitter",
    opts = function(_, opts)
      opts.ensure_installed = opts.ensure_installed or {}
      table.insert(opts.ensure_installed, "odin") -- If parser is available in nvim-treesitter
    end,
  },

  -- LSP: ols
  {
    "neovim/nvim-lspconfig",
    opts = {
      -- oline renders OLS's hints itself, so disable LazyVim's native copy.
      inlay_hints = { exclude = { "vue", "odin" } },
      servers = {
        ols = {
          mason = false, -- Uncomment if you built ols yourself and don't want Mason shim issues
          -- Same defaults the Zed extension passes to OLS.
          settings = {
            enable_hover = true,
            enable_document_symbols = true,
            enable_snippets = true,
            enable_references = true,
            enable_inlay_hints_params = true,
            enable_inlay_hints_default_params = true,
            enable_inlay_hints_implicit_return = false,
            enable_inlay_hints_optional_result = false,
          },
          cmd = { "ols" }, -- if needed
          init_options = {
            enable_hover = true,
            enable_document_symbols = true,
            enable_snippets = true,
            enable_references = true,
            enable_inlay_hints_params = true,
            enable_inlay_hints_default_params = true,
            enable_inlay_hints_implicit_return = false,
            enable_inlay_hints_optional_result = false,
            -- Example collections (adjust to your setup)
            -- collections = {
            --   { name = "core", path = vim.fn.expand("~/odin/core") },
            -- },
            checker_args = "-strict-style -vet", -- optional
          },
        },
      },
    },
  },

  -- Formatting with conform.nvim (LazyVim already includes it)
  {
    "stevearc/conform.nvim",
    opts = {
      formatters_by_ft = {
        odin = { "odinfmt" },
      },
      formatters = {
        odinfmt = {
          command = "odinfmt",
          args = { "-stdin" }, -- Important for stdin support
          stdin = true,
        },
      },
    },
  },
}
