{ inputs }:
let
  identity = import ./identity.nix;
  specialArgs = host: { inherit inputs host identity; };
  homeModules =
    host: roles: map (role: ../roles + "/${role}.nix") roles ++ [ (../hosts + "/${host}.nix") ];
in
{
  # Standalone Home Manager configuration for a Linux host
  mkHome =
    {
      system,
      host,
      roles,
    }:
    inputs.home-manager.lib.homeManagerConfiguration {
      pkgs = inputs.nixpkgs.legacyPackages.${system};
      extraSpecialArgs = specialArgs host;
      modules = homeModules host roles;
    };

  # nix-darwin system with Home Manager as a module, so one switch applies both
  mkDarwin =
    {
      system,
      host,
      roles,
    }:
    inputs.nix-darwin.lib.darwinSystem {
      specialArgs = specialArgs host;
      modules = [
        ../darwin
        inputs.home-manager.darwinModules.home-manager
        {
          nixpkgs.hostPlatform = system;
          home-manager = {
            useGlobalPkgs = true;
            # ~/.nix-profile like standalone HM: Codium's tool paths are shared with Linux
            useUserPackages = false;
            backupFileExtension = "backup";
            extraSpecialArgs = specialArgs host;
            users.${identity.user}.imports = homeModules host roles;
          };
        }
      ];
    };
}
