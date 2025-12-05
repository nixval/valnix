{ pkgs, ... }:

{
  programs.tmux = {
    enable = true;
    mouse = true;
    prefix = "C-a";
    keyMode = "vi";
    baseIndex = 1;
    
    extraConfig = ''
      set -g status-position top
      set -g renumber-windows on
    '';
  };
}
