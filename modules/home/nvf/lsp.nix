# modules/editors/neovim/lsp.nix
{ ... }:

{
  programs.nvf.settings = {
    # ----------------------------------------------------
    # Language Server Protocol (LSP)
    # ----------------------------------------------------
    vim.lsp.servers.astro.enable = true;
    vim.lsp.servers.bashls.enable = true; 
    vim.lsp.servers.yamlls.enable = true;

    # ----------------------------------------------------
    # Formatter (Conform)
    # ----------------------------------------------------
    vim.formatter.conform-nvim = {
      enable = true;
      setupOpts.formatters_by_ft = {
        javascript = [ "prettier" ];
        typescript = [ "prettier" ];
        javascriptreact = [ "prettier" ];
        typescriptreact = [ "prettier" ];
        astro = [ "prettier" ];
        css = [ "prettier" ];
        html = [ "prettier" ];
        markdown = [ "prettier" ];
        json = [ "prettier" ];
        jsonc = [ "prettier" ];
        yaml = [ "prettier" ]; 
        
        lua = [ "stylua" ];
        nix = [ "nixpkgs-fmt" ];
        
        sh = [ "shfmt" ];
        bash = [ "shfmt" ];
        zsh = [ "shfmt" ];
        
        toml = [ "taplo" ]; 
        rust = [ "rustfmt" ];
        };
    };

    # ----------------------------------------------------
    # Linter (nvim-lint)
    # ----------------------------------------------------
    vim.diagnostics.nvim-lint = {
      enable = true;
      linters_by_ft = {
        javascript = [ "eslint" ];
        typescript = [ "eslint" ];
        javascriptreact = [ "eslint" ];
        typescriptreact = [ "eslint" ];
      };
    };
  };
}
