{
  description = "Neffi42 dotfiles";

  inputs = {
    nixpkgs.url = "github:NixOS/nixpkgs/nixpkgs-unstable";
    home-manager = {
      url = "github:nix-community/home-manager";
      inputs.nixpkgs.follows = "nixpkgs";
    };
    plasma-manager = {
      url = "github:nix-community/plasma-manager";
      inputs.nixpkgs.follows = "nixpkgs";
      inputs.home-manager.follows = "home-manager";
    };
    nix-darwin = {
      url = "github:nix-darwin/nix-darwin";
      inputs.nixpkgs.follows = "nixpkgs";
    };
    nix-flatpak.url = "github:gmodena/nix-flatpak/?ref=latest";

    hex = {
      url = "github:anomalyco/hex";
      inputs.nixpkgs.follows = "nixpkgs";
      inputs.home-manager.follows = "home-manager";
    };

    # zsh plugin sources not packaged in nixpkgs
    ohmyzsh = {
      url = "github:ohmyzsh/ohmyzsh";
      flake = false;
    };
    zephyr = {
      url = "github:mattmc3/zephyr";
      flake = false;
    };
  };

  outputs =
    inputs@{ nixpkgs, ... }:
    let
      lib = import ./lib { inherit inputs; };
      systems = [
        "x86_64-linux"
        "aarch64-linux"
        "aarch64-darwin"
      ];
      forAllSystems = f: nixpkgs.lib.genAttrs systems (system: f nixpkgs.legacyPackages.${system});
    in
    {
      homeConfigurations = {
        "neffi@numeroter-arch" = lib.mkHome {
          system = "x86_64-linux";
          host = "numeroter-arch";
          roles = [
            "base"
            "dev"
            "desktop"
          ];
        };
        "neffi@fedora-traefik-labs" = lib.mkHome {
          system = "x86_64-linux";
          host = "fedora-traefik-labs";
          roles = [
            "base"
            "dev"
            "desktop"
            "work"
          ];
        };
        "neffi@oliver" = lib.mkHome {
          system = "x86_64-linux";
          host = "oliver";
          roles = [ "base" ];
        };
        "neffi@raspberrypi" = lib.mkHome {
          system = "aarch64-linux";
          host = "raspberrypi";
          roles = [ "base" ];
        };
      };

      darwinConfigurations.nyx = lib.mkDarwin {
        system = "aarch64-darwin";
        host = "nyx";
        roles = [
          "base"
          "dev"
          "desktop"
        ];
      };

      formatter = forAllSystems (pkgs: pkgs.nixfmt-tree);
    };
}
