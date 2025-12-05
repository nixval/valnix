{ config, lib, inputs, ... }: let
  utils = inputs.nixCats.utils;
in {
  imports = [
    inputs.nixCats.homeModule
  ];
  config = {
    nixCats = {
      enable = true;
      packageNames = [ "nixCats" ]; # Command terminalnya nanti: nixCats (atau aliasnya)

      luaPath = ./lua; # Folder lua ada di sebelah file ini

      # Dependensi Runtime (LSP, Formatter, ripgrep, dll)
      categoryDefinitions.replace = ({ pkgs, settings, categories, extra, name, mkPlugin, ... }@packageDef: {
        lspsAndRuntimeDeps = {
          general = with pkgs; [
            # Tools wajib Kickstart
            ripgrep
            fd
            curl
            git
            
            # LSP Dasar (Contoh: Lua & Nix)
            lua-language-server
            nixd
            stylua
          ];
        };

        # Plugin yang diload saat startup
        startupPlugins = {
          general = with pkgs.vimPlugins; [
            # --- Package Manager Bridge ---
            lze
            
            # --- Theme ---
            tokyonight-nvim 
            
            # --- Core Kickstart Plugins ---
            telescope-nvim
            telescope-fzf-native-nvim
            plenary-nvim
            nvim-treesitter.withAllGrammars
            
            # --- UI ---
            lualine-nvim
            gitsigns-nvim
            which-key-nvim
            web-devicons
            
            # --- LSP & Autocomplete ---
            nvim-lspconfig
            fidget-nvim
            blink-cmp # Kita pakai blink (lebih cepat) ganti cmp biasa, atau cmp biasa juga boleh
            lazydev-nvim
            friendly-snippets
            
            # --- Autoformat ---
            conform-nvim
            
            # --- Mini ---
            mini-nvim
          ];
        };
      });

      # Definisi Paket
      packageDefinitions.replace = {
        myKickstart = {pkgs, name, ... }: {
          settings = {
            wrapRc = true;
            aliases = [ "vim" "nvim" ]; # Alias command
            neovim-unwrapped = inputs.nixpkgs.legacyPackages.${pkgs.system}.neovim;
          };
          categories = {
            general = true;
          };
        };
      };
    };
  };
}
