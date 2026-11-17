return {
  "neovim/nvim-lspconfig",
  opts = {
    servers = {
      clangd = {
        -- This extends LazyVim's default cmd arguments instead of overwriting them
        cmd = {
          "clangd",
          "--enable-config", -- 🌟 This forces clangd to read your global config.yaml
          "--background-index",
          "--clang-tidy",
          "--completion-style=detailed",
        },
      },
    },
  },
}
