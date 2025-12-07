{ pkgs, ... }:

{
  home.packages = (with pkgs; [
    # hyprland-qtutils
    nh
    ripgrep
    eza
    jq
    fd
    tldr
  ])
  ++ 
  (with pkgs.stable; [
  ]);
}
