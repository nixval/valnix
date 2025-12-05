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
        categoryDefinitions.replace = ({ pkgs, settings, categories, extra, name, mkNvimPlugin, ... }@packageDef: {
          
          # 1. IMPORTANT: Point to your Lua directory
          lspsAndRuntimeDeps = {
            general = [
              # Link the 'lua' folder we created to the Neovim runtime
              (pkgs.callPackage ({ runCommand, ... }:
                runCommand "liyan-lua-config" { } ''
                  mkdir -p $out/lua
                  cp -r ${./../../lua}/* $out/lua/
                '') { })
            ];
          };

          # 2. Your Startup Settings
          startupPlugins = {
             # This loads your init.lua automatically
            general = [
              (pkgs.vimUtils.buildVimPlugin {
                name = "liyan-config";
                src = ./../../lua; # Needs to match your directory structure relative to this nix file
              })
            ];
          };

          # 3. Your Plugins (Ensure these are listed here)
          optionalPlugins = {
            general = with pkgs.vimPlugins; [
              # Core
              plenary-nvim
              telescope-nvim
              telescope-fzf-native-nvim
              nvim-treesitter.withAllGrammars
              
              # LSP & Completion
              nvim-lspconfig
              blink-cmp
              # dependencies for snippets if needed
              luasnip 
              friendly-snippets
            ];
          };
      });

      # Definisi Paket
      packageDefinitions.replace = {
        nixCats = {pkgs, name, ... }: {
          settings = {
            wrapRc = true;
            aliases = [ "vim" "nvim" ]; # Alias command
            neovim-unwrapped = pkgs.neovim-unwrapped;
            # neovim-unwrapped = inputs.nixpkgs.legacyPackages.${pkgs.system}.neovim;
          };
          categories = {
            general = true;
          };
        };
      };
    };
  };
}
