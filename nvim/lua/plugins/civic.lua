-- return {
--   "rivethorn/civic",
--   lazy = true,
--   -- ft = "civic",
--   config = function(plugin)
--     vim.opt.rtp:append(plugin.dir .. "/nvim")
--     require("civic").setup()
--   end,
return {
  dir = "~/work/c/civic/nvim",   -- the plugin lives in this subdirectory of the repo
  name = "civic",                -- so lazy registers it under the right name
  dev = true,                    -- tells lazy it's a local default (skips clone attempts)
  lazy = true,
  ft = "civic",                  -- loads when a .cv file is opened
}
