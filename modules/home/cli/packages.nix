# modules/home/cli/packages.nix
{ pkgs, ... }:

{
  home.packages = (with pkgs; [
    fzf             # A command-line fuzzy finder
    zoxide          # A smarter cd command
    starship
    # neovim

    # -- System Info --
    fastfetch       # Like neofetch, but much faster because it's written in C
    onefetch        # Git repository summary on your terminal

  ])
  ++ 
  (with pkgs.stable; [
    # -- Archives --
    zip
    unzip
    unrar
    p7zip
    wallust
    quickshell

    # -- Networking & Internet --
    wget
    curl
    aria2           # Lightweight multi-protocol & multi-source download utility
    curlie          # Frontend to curl that adds the ease of use of httpie
    
    # -- File Transfer & Sharing (Underrated Gems) --
    croc            # Easily and securely send things from one computer to another
    magic-wormhole  # Securely transfer data between computers (alternative to croc)

    # -- System Monitoring --
    btop            # Resource monitor that shows usage and stats for processor, memory, disks, network and processes
    htop            # Interactive process viewer
    iftop           # Display bandwidth usage on an interface by host
    jq              # A lightweight and flexible command-line JSON processor
    yq-go           # Portable command-line YAML processor
    
    # -- Disk & Filesystem Utilities --
    duf             # Disk Usage/Free Utility - a better 'df' alternative
    dust            # A more intuitive version of 'du' written in Rust
    ncdu            # Disk usage analyzer with an ncurses interface (interactive)
    trash-cli       # Command line interface to the freedesktop.org trashcan (safer than 'rm')

    # -- Productivity & Developer Tools --
    tldr            # Simplified and community-driven man pages
    entr            # Run arbitrary commands when files change (excellent for dev loops)
    glow            # Render markdown on the CLI, with pizzazz!
    hyperfine       # A command-line benchmarking tool (great for testing script speed)
    navi            # An interactive cheatsheet tool for the command-line

    # -- Modern CLI Replacements (Rust/Go based) --
    # bat             # A cat(1) clone with wings (syntax highlighting)
    eza             # A modern replacement for ls
    fd              # A simple, fast and user-friendly alternative to 'find'
    ripgrep         # Recursively searches directories for a regex pattern (grep replacement)
    cmatrix
    cowsay
    fortune
    sl
    figlet
    lolcat
    toilet
    cbonsai
    
    # obs-studio
    # gimp
  ]);
}
