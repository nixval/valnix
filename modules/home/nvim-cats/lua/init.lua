-- Main Entry Point
require("core.options")
require("core.keymaps")
require("plugins.treesitter")
require("plugins.lsp")
require("plugins.init")

-- Print a welcome message
vim.api.nvim_create_autocmd("User", {
  pattern = "VeryLazy",
  callback = function()
    print("Welcome to LiyanVim (NixCats Edition)")
  end,
})
