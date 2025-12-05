{ pkgs, ... }:

{
  programs.fish = {
    enable = true;

    # Aliases
    shellAliases = {
      # ls = "eza --icons";
      # ll = "eza -l --icons --git -a";
      # cat = "bat";
      # grep = "rg";
      # find = "fd";
      
      # Quick access to reload home-manager
      hm-switch = "nix run home-manager/master -- switch --flake .#liyan";
    };

    # Interactive initialization only
    # Keeps TTY safe by avoiding GUI commands here
    interactiveShellInit = ''
      set fish_greeting # Disable greeting
      bind \cc cancel-commandline
  
      # Optional: Keep other bindings standard
      set -g fish_key_bindings fish_default_key_bindings
    '';

    # Plugins can be added here if needed in the future
    plugins = [];
  };
}
