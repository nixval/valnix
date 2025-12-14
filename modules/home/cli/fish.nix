{ pkgs, config, ... }:

{
  programs.mise = {
    enable = true;
    enableFishIntegration = true;
  };
  programs.fish = {
    enable = true;

    # Aliases
    shellAliases = {
      ls = "eza --icons";
      ll = "eza -l --icons --git -a";
      cat = "bat";
      grep = "rg";
      find = "fd";
      
      # Quick access to reload home-manager
      hmswitch = "nix run home-manager/master -- switch --flake ~/github/repo/nixval/valnix#nixval";
      nixnh = "nh home switch ~/github/repo/nixval/valnix";
    };

    # Interactive initialization only
    # Keeps TTY safe by avoiding GUI commands here
    interactiveShellInit = ''
      set fish_greeting # Disable greeting
      # bind \cc cancel-commandline
      # Optional: Keep other bindings standard
      # set -g fish_key_bindings fish_default_key_bindings
      fish_add_path --path ${config.home.homeDirectory}/.cache/.bun/bin
    '';
    functions = {
      # Force hyprpm to use system compilers (Arch) instead of Nix/Mise toolchains
      hyprpm = "CC=/usr/bin/gcc CXX=/usr/bin/g++ command hyprpm $argv";
      ddev = ''
        env XDG_CONFIG_HOME=$PWD/.dev/config \
            XDG_STATE_HOME=$PWD/.dev/state \
            cargo run -- $argv
      '';
    };
    # Plugins can be added here if needed in the future
    plugins = [
      { name = "autopair"; src = pkgs.fishPlugins.autopair.src; }
      { name = "done"; src = pkgs.fishPlugins.done.src; }
      { name = "fzf-fish"; src = pkgs.fishPlugins.fzf-fish.src; }
      { name = "sponge"; src = pkgs.fishPlugins.sponge.src; } 
    ];
  };
  programs.zoxide = {
    enable = true;
    enableFishIntegration = true;
    options = [ "--cmd cd" ];
  };
  programs.fzf = {
    enable = true;
    enableFishIntegration = true;
  };
}
