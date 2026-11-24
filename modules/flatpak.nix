# Flathub apps in the user flatpak installation, applied on switch (Linux desktop hosts)
{
  inputs,
  lib,
  host,
  ...
}:
{
  imports = [ inputs.nix-flatpak.homeManagerModules.nix-flatpak ];

  services.flatpak = {
    enable = true;
    packages = [
      "com.discordapp.Discord"
      "com.spotify.Client"
      "com.vysp3r.ProtonPlus"
      "it.mijorus.gearlever"
      "md.obsidian.Obsidian"
      "org.ferdium.Ferdium"
      "org.jellyfin.JellyfinDesktop"
      "org.localsend.localsend_app"
      "org.videolan.VLC"
    ]
    ++ lib.optionals (host == "fedora-traefik-labs") [
      "com.slack.Slack"
      "us.zoom.Zoom"
    ];
  };
}
