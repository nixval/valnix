local lspconfig = require("lspconfig")
local blink = require("blink.cmp")

-- Setup Blink CMP (Completion)
blink.setup({
  keymap = { preset = 'default' },
  appearance = {
    use_nvim_cmp_as_default = true,
    nerd_font_variant = 'mono'
  },
  sources = {
    default = { 'lsp', 'path', 'snippets', 'buffer' },
  },
  signature = { enabled = true }
})

-- Capabilities for LSP to work with Blink
local capabilities = blink.get_lsp_capabilities()

-- List of servers you installed via Nix
-- Add the names here matching the lspconfig server names
local servers = { 
  "lua_ls", 
  "nil_ls", -- Nix LSP
  "clangd", 
  -- Add python or others if installed
}

for _, server in ipairs(servers) do
  -- Check if the binary actually exists before setting it up to avoid errors
  if vim.fn.executable(lspconfig[server].document_config.default_config.cmd[1]) == 1 then
    lspconfig[server].setup({
      capabilities = capabilities,
      settings = {
        Lua = {
          diagnostics = { globals = { "vim" } },
        },
      },
    })
  end
end
