{
  description = "FlexNix 3.0 — Liyan's CLI Centric Config on Arch";

  inputs = {
    # -- Core --
    # Default to Unstable (Rolling)
    nixpkgs.url = "github:NixOS/nixpkgs/nixpkgs-unstable";

    # Stable Fallback (25.11 released Nov 2025)
    nixpkgs-stable.url = "github:NixOS/nixpkgs/nixos-25.11";

    # Home Manager
    home-manager = {
      url = "github:nix-community/home-manager";
      inputs.nixpkgs.follows = "nixpkgs";
    };

    nvf = {
      url = "github:notashelf/nvf";
      inputs.nixpkgs.follows = "nixpkgs";
    };

    nix-flatpak.url = "github:gmodena/nix-flatpak";
  };

  outputs = { self, nixpkgs, home-manager, nix-flatpak, nixpkgs-stable, ... } @ inputs:
    let
      # Define system architecture
      system = "x86_64-linux";
      
      # Overlay to access stable packages via pkgs.stable
      overlayStable = final: prev: {
        stable = import inputs.nixpkgs-stable {
          inherit system;
          config.allowUnfree = true;
        };
      };

      # Combine overlays
      globalOverlays = [ overlayStable ];
      
      # Helper to instantiate pkgs with overlays
      pkgs = import nixpkgs {
        inherit system;
        overlays = globalOverlays;
        config.allowUnfree = true;
      };

    in {
      # Formatter for 'nix fmt'
      formatter.${system} = pkgs.nixfmt-rfc-style;

      # Home Manager Configuration Entry
      homeConfigurations = {
        "nixval" = home-manager.lib.homeManagerConfiguration {
          inherit pkgs;

          # Pass inputs to modules for direct flake usage
          extraSpecialArgs = {
            inherit inputs;
            username = "nixval";
            # Assuming 'arch' as hostname, adjustable in home.nix if needed
            hostname = "Arch"; 
          };

          modules = [
            # Point this to your actual home.nix file location
            ./modules/home.nix 
            nix-flatpak.homeManagerModules.nix-flatpak
          ];
        };
      };
      nix.settings = {
    substituters = [
      "https://cache.nixos.org"
      "https://nix-community.cachix.org"
    ];
    trusted-public-keys = [
      "cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY="
      "nix-community.cachix.org-1:mB9FSh9qf2dCimDSUo8Zy7bkq5CX+/rkCWyvRCYg3Fs="
    ];
  };
    };
}
