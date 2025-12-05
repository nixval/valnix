{ config, pkgs, ... }:

{
  # -- User Metadata --
  home.username = "liyan";
  home.homeDirectory = "/home/liyan";

  # -- Package Management --
  home.packages = with pkgs; [
    # 1. Core CLI Tools (Unstable by default from flake.nix)
    ripgrep      # Fast search tool (better grep)
    eza          # Modern ls replacement
    jq           # JSON processor
    fd           # Simple, fast and user-friendly alternative to 'find'
    tldr         # Simplified man pages

    # 2. Example of using the STABLE overlay
    # This pulls from nixos-25.11 as defined in your flake overlay
    # Syntax: pkgs.stable.<package_name>
    # stable.htop 
  ];

  # -- Program Configurations --
  # Using 'programs.<name>' allows Home Manager to manage the config files
  # and shell integrations automatically.

  # Neovim
  # programs.neovim = {
  #   enable = true;
  #   defaultEditor = true;
  #   viAlias = true;
  #   vimAlias = true;
  #   # Note: If you have an existing ~/.config/nvim, this might conflict
  #   # unless you source it or manage lua config here. 
  #   # For now, we just install the binary with sensible defaults.
  # };
  programs.fish = {
    enable = true;

    # Aliases: Portable shortcuts
    shellAliases = {
      ls = "eza --icons";
      ll = "eza -l --icons --git -a";
      cat = "bat";
      grep = "rg";
      
      # Safer update command
      # You can add: "hm-switch" = "nix run home-manager/master -- switch --flake .#liyan";
    };

    # Logic meant for interactive sessions only
    # Avoid putting heavy GUI commands here to prevent TTY breakage
    interactiveShellInit = ''
      set fish_greeting # Disable greeting message
      
      # Bindings or other init logic can go here.
      # Since we use Home Manager, we don't need 'starship init fish' here manually.
      # It is handled by the module below.
    '';

    # Enable plugins managed by Nix
    plugins = [
      # Example: fzf-fish integration (optional, safer to use programs.fzf integration first)
    ];
  };

  # -- Starship Prompt --
  programs.starship = {
    enable = true;
    
    # This automatically adds 'starship init fish' to config.fish
    # in the correct order, preventing syntax errors.
    enableFishIntegration = true;

    # Configuration written to ~/.config/starship.toml
    # You can migrate your old TOML content here later.
    settings = {
      add_newline = false;
      # character = {
      #   success_symbol = "[➜](bold green)";
      #   error_symbol = "[➜](bold red)";
      # };
    };
  };
  # Tmux - Terminal Multiplexer
  programs.tmux = {
    enable = true;
    mouse = true;
    prefix = "C-a"; # Ctrl+a is often preferred over C-b
    keyMode = "vi";
    baseIndex = 1;  # Start windows at 1, not 0
    # Custom config example
    extraConfig = ''
      set -g status-position top
      set -g renumber-windows on
    '';
  };

  # Bat - Cat clone with syntax highlighting
  programs.bat = {
    enable = true;
    config = {
      theme = "Dracula";
      italic-text = "always";
    };
  };

  # FZF - Fuzzy Finder
  programs.fzf = {
    enable = true;
    enableZshIntegration = true; # Assuming you use Zsh on Arch
    enableFishIntegration = true;
  };

  # Yazi - Terminal File Manager
  programs.yazi = {
    enable = true;
    enableZshIntegration = true;
    # Yazi settings can be complex, enabling it creates the basic toml configs
    settings = {
      manager = {
        show_hidden = true;
        sort_by = "alphabetical";
        sort_sensitive = false;
        sort_reverse = false;
        sort_dir_first = true;
      };
    };
  };

  # Git Identity
  # programs.git = {
  #   enable = true;
  #   userName = "liyan";
  #   # userEmail = "email@anda.com"; # Uncomment and set this
  # };

  # -- Environment Variables --
  home.sessionVariables = {
    EDITOR = "nvim";
    VISUAL = "nvim";
  };

  # -- State Version --
  # This determines the Home Manager release that your configuration is compatible with.
  # It helps avoid breakage when a new Home Manager release introduces backward
  # incompatible changes.
  home.stateVersion = "25.11"; 

  # Let Home Manager install and manage itself.
  programs.home-manager.enable = true;
}
