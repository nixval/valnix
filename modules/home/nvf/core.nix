{ lib, ... }:

{
  programs.nvf.settings = {
    # ----------------------------------------------------
    # BASIC OPTIONS
    # ----------------------------------------------------
    vim.options = {
      shiftwidth = 2;
      tabstop = 2;
      expandtab = true;
      clipboard = "unnamedplus";
      splitbelow = true;
      splitright = true;
      wrap = false;
      undofile = true;
      undodir = lib.generators.mkLuaInline "vim.fn.stdpath('state') .. '/undo'";
      
      # UX Improvements
      scrolloff = 8;
      sidescrolloff = 8;
    };
    vim.lineNumberMode = "relNumber";

    # ----------------------------------------------------
    # GIT INTEGRATION
    # ----------------------------------------------------
    vim.git.gitsigns.enable = true;

    # ----------------------------------------------------
    # TREESITTER
    # ----------------------------------------------------
    vim.treesitter.enable = true;
    vim.languages = {
      nix.enable = true;
      lua.enable = true;
      ts.enable = true;
      go.enable = true;
      astro.treesitter.enable = true;
      html.treesitter.enable = true;
      css.treesitter.enable = true;
      markdown.treesitter.enable = true;
      bash.treesitter.enable = true;
    };

    # ----------------------------------------------------
    # AUTOCOMPLETE & SNIPPETS
    # ----------------------------------------------------
    vim.autocomplete.nvim-cmp = {
      enable = true;
      # ERROR FIX: 'formatOnPopup' does not exist.
      # We enable lspkind below to handle icons instead.
    };

    # Enable LSPKind for icons in the popup menu
    vim.lsp.lspkind.enable = true;
    
    # ----------------------------------------------------
    # CODING UTILITIES
    # ----------------------------------------------------
    vim.autopairs.nvim-autopairs.enable = true;
    vim.comments.comment-nvim.enable = true;
  };
}
