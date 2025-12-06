{ pkgs, ... }:

{
  home.packages = (with pkgs; [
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
