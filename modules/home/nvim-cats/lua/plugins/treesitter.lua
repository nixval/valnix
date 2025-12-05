-- Configure Treesitter
local ok, ts = pcall(require, "nvim-treesitter.configs")
if not ok then return end

ts.setup({
  highlight = { enable = true },
  indent = { enable = true },
  -- Parsers are managed by Nix, so we don't auto-install
  auto_install = false,
  ensure_installed = {},
})
