{ config, pkgs, ... }:

{
  # -- Modular Imports --
  imports = [
    ./home/cli/packages.nix
    ./home/cli/fish.nix
    ./home/cli/fzf.nix
    ./home/cli/starship.nix
    ./home/cli/tmux.nix
    ./home/cli/yazi.nix
    ./home/nvf
  ];

  # -- User Metadata --
  home.username = "liyan";
  home.homeDirectory = "/home/liyan";

  # -- General Packages --
  # Packages that don't need specific configuration modules go here
  home.packages = with pkgs; [
    ripgrep
    eza
    jq
    fd
    tldr
    # fastfetch # Optional: System info tool often used with Hyprland
  ];

  # -- Session Variables --
  home.sessionVariables = {
    EDITOR = "nvim";
    VISUAL = "nvim";
  };

  # -- State Version --
  home.stateVersion = "25.11"; 
  programs.home-manager.enable = true;
}
