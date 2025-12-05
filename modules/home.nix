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
    # ./home/nvf
    ./home/nvim-cats/default.nix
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
  # nixCats = {
  #   enable = true;
  #   packageNames = [ "nixCats" ];
  # };
  # ---------------------------------------------------------------------------
  # FLATPAK CONFIGURATION
  # ---------------------------------------------------------------------------
  services.flatpak = {
    enable = true;
   
    # Automatically add Flathub repo
    remotes = [
      {
        name = "flathub";
        location = "https://dl.flathub.org/repo/flathub.flatpakrepo";
      }
    ];

    # List of Flatpaks to install
    # Format: "App ID"
    packages = [
      "com.spotify.Client"
      "com.discordapp.Discord"
      "org.telegram.desktop"
      "com.obsproject.Studio" # If you prefer OBS via Flatpak
    ];

    # Update policy
    update.auto = {
      enable = true;
      onCalendar = "weekly"; # or "daily"
    };
    };
  # -- Session Variables --
  home.sessionVariables = {
    EDITOR = "nvim";
    VISUAL = "nvim";
  };

  # -- State Version --
  home.stateVersion = "25.11"; 
  programs.home-manager.enable = true;
}
