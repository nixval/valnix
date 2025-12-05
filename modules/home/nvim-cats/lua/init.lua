-- modules/home/nvim-cats/lua/init.lua

-- 1. OPTIONS DASAR
vim.g.mapleader = ' '
vim.g.maplocalleader = ' '
vim.opt.number = true
vim.opt.relativenumber = true
vim.opt.mouse = 'a'
vim.opt.clipboard = 'unnamedplus'
vim.opt.breakindent = true
vim.opt.undofile = true
vim.opt.ignorecase = true
vim.opt.smartcase = true
vim.opt.updatetime = 250
vim.opt.timeoutlen = 300

-- 2. LOAD PLUGINS (NixCats sudah mendownloadnya, kita tinggal setup)

-- Theme: Tokyonight
require("tokyonight").setup({ style = "storm" })
vim.cmd.colorscheme 'tokyonight'

-- Gitsigns
require('gitsigns').setup()

-- Which Key
require('which-key').setup()

-- Telescope
require('telescope').setup {
  defaults = { mappings = { i = { ['<C-u>'] = false, ['<C-d>'] = false } } },
}
pcall(require('telescope').load_extension, 'fzf')
local builtin = require 'telescope.builtin'
vim.keymap.set('n', '<leader>sh', builtin.help_tags, { desc = '[S]earch [H]elp' })
vim.keymap.set('n', '<leader>sk', builtin.keymaps, { desc = '[S]earch [K]eymaps' })
vim.keymap.set('n', '<leader>sf', builtin.find_files, { desc = '[S]earch [F]iles' })
vim.keymap.set('n', '<leader>sg', builtin.live_grep, { desc = '[S]earch [G]rep' })

-- Treesitter
require('nvim-treesitter.configs').setup {
  highlight = { enable = true },
  indent = { enable = true },
}

-- Lualine
require('lualine').setup {
  options = { icons_enabled = false, component_separators = '|', section_separators = '' },
}

-- LSP Config
local lspconfig = require 'lspconfig'
local capabilities = require('blink.cmp').get_lsp_capabilities()

-- Setup Lua LSP
lspconfig.lua_ls.setup { capabilities = capabilities }
-- Setup Nix LSP
lspconfig.nixd.setup { capabilities = capabilities }

-- Blink CMP (Autocompletion)
require('blink.cmp').setup {
  keymap = { preset = 'default' },
  appearance = {
    use_nvim_cmp_as_default = true,
    nerd_font_variant = 'mono'
  },
  sources = {
    default = { 'lsp', 'path', 'snippets', 'buffer' },
  },
}
