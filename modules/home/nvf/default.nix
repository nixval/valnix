{ inputs, pkgs, lib, ... }:

{
  imports = [
    inputs.nvf.homeManagerModules.default
    ./core.nix
    ./lsp.nix
    ./plugins.nix
    ./ui.nix
    ./keymaps.nix
    ./terminal.nix
    ./session.nix
    ./debugger.nix
  ];
  # 1. Install external tools required by formatters/linters
  home.packages = with pkgs; [
    # Formatters & Linters
    nixfmt-classic        # Nix
    stylua                # Lua
    nodePackages.prettier # Web (JS/TS/HTML/CSS)
    eslint_d              # JS/TS Linter (faster than plain eslint)

    # Treesitter dependencies (to clear checkhealth warnings)
    nodejs                # Required by some parsers/LSPs
    tree-sitter           # Required for manual grammar installs
    gcc                   # Required for compiling parsers
  ];
  programs.nvf = {
    enable = true;
    enableManpages = true;
    settings = {};
  };
}
