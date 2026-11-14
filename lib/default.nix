{ inputs }:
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
      extraSpecialArgs = {
        inherit inputs host;
        identity = import ./identity.nix;
      };
      modules = map (role: ../roles + "/${role}.nix") roles ++ [ (../hosts + "/${host}.nix") ];
    };
}
