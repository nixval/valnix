# modules/home/cli/packages.nix
{ pkgs, ... }:

{
  home.packages = with pkgs; [
    # -- Archives --
    zip
    unzip
    unrar
    p7zip

    # -- Networking & Internet --
    wget
    curl
    aria2           # Lightweight multi-protocol & multi-source download utility
    curlie          # Frontend to curl that adds the ease of use of httpie

    # -- System Monitoring --
    btop            # Resource monitor that shows usage and stats for processor, memory, disks, network and processes
    htop            # Interactive process viewer
    iotop           # Top-like UI used to view I/O usage information
    iftop           # Display bandwidth usage on an interface by host

    # -- Modern CLI Replacements (Rust-based mostly) --
    bat             # A cat(1) clone with wings (syntax highlighting)
    eza             # A modern replacement for ls
    fd              # A simple, fast and user-friendly alternative to 'find'
    ripgrep         # recursively searches directories for a regex pattern (grep replacement)
    fzf             # A command-line fuzzy finder
    zoxide          # A smarter cd command
    jq              # A lightweight and flexible command-line JSON processor
    yq-go           # Portable command-line YAML processor

    # -- System Info --
    fastfetch       # Like neofetch, but much faster because it's written in C
    onefetch        # Git repository summary on your terminal

    # -- Fun & Ricing --
    cmatrix         # Matrix screen saver
    cowsay          # Configurable talking cow
    cowlol          # Cowsay but with lolcat support (optional, or just pipe to lolcat)
    fortune         # Print a random, hopefully interesting, adage
    sl              # Steam Locomotive (runs a train if you mistype 'ls')
    figlet          # Program for making large letters out of ordinary text
    lolcat          # Rainbow coloring for text
    toilet          # Display large colourful characters
    cbonsai         # Grow a bonsai tree in your terminal
  ];
}
