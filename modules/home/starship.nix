{ pkgs, config, ... }:

{
  programs.starship = {
    enable = true;
    enableFishIntegration = true; # Auto-adds init script to fish
    enableZshIntegration = true;
  };

  # Direct Source Method
  # Instead of rewriting the config in Nix, we source the TOML file directly.
  # This preserves your exact formatting, colors, and symbols without parsing errors.
  # The path '../../starship.toml' refers to the file in the flake root.
  xdg.configFile."starship.toml".source = ../../starship.toml;
}
