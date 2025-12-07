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
    # --- Fonts ---
    # Essential fonts for UI and coding
    noto-fonts
    noto-fonts-cjk-sans # Kanji/Hanzi support
    # noto-fonts-emoji    # Emoji support
    nerd-fonts.jetbrains-mono 
    nerd-fonts.symbols-only

    # --- Theming Tools ---
    # GUI to set GTK themes easily if configs fail
    nwg-look 
    
    # Cursor theme
    bibata-cursors
  ])
  ++ 
  (with pkgs.stable; [
  ]);
  gtk = {
    enable = true;
    
    theme = {
      name = "Adwaita-dark";
      package = pkgs.gnome-themes-extra;
    };

    iconTheme = {
      name = "Adwaita";
      package = pkgs.adwaita-icon-theme;
    };

    cursorTheme = {
      name = "Bibata-Modern-Ice";
      package = pkgs.bibata-cursors;
    };

    gtk3.extraConfig = {
      gtk-application-prefer-dark-theme = 1;
    };

    gtk4.extraConfig = {
      gtk-application-prefer-dark-theme = 1;
    };
  };
}
