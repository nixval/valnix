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
    # --- Dependencies Wajib (Telescope) ---
    ripgrep 
    fd
    wakatime-cli

    # --- Formatters & Linters (LENGKAP) ---
    nixfmt-classic        # Nix
    stylua                # Lua
    nodePackages.prettier # Web (JS/TS/HTML/CSS/YAML/JSON)
    eslint_d              # JS/TS Linter
    
    # Tambahan Baru:
    shfmt                 # Shell / Bash / Zsh (Wajib buat Linux user!)
    taplo                 # TOML (Config umum Rust/Cargo)
    rustfmt               # Rust
    yaml-language-server  # YAML (Opsional, buat linter)

    # --- Build Dependencies ---
    nodejs                
    tree-sitter           
    gcc                   
  ];

  programs.nvf = {
    enable = true;
    enableManpages = true;
    settings = {};
    # plugins = {
    #   wakatime.enable = true;
    # };
  };
}
