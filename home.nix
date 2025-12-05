{ config, pkgs, ... }:

{
  # -- Modular Imports --
  imports = [
    ./modules/home/bat.nix
    ./modules/home/fish.nix
    ./modules/home/fzf.nix
    # ./modules/home/git.nix
    # ./modules/home/nvf.nix
    ./modules/home/starship.nix
    ./modules/home/tmux.nix
    ./modules/home/yazi.nix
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
