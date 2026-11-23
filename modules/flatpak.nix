# Flathub apps in the user flatpak installation, applied on switch (Linux desktop hosts)
{ inputs, ... }:
{
  imports = [ inputs.nix-flatpak.homeManagerModules.nix-flatpak ];

  services.flatpak = {
    enable = true;
    packages = [ "md.obsidian.Obsidian" ];
  };
}
