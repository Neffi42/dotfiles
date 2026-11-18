{ config, lib, ... }:
{
  imports = [ ../modules/cloudsync.nix ];

  home.sessionVariables = {
    BROWSER = "open";
    HOMEBREW_NO_ANALYTICS = "1";
    # colima (Homebrew)
    DOCKER_HOST = "unix://${config.xdg.configHome}/colima/default/docker.sock";
    TESTCONTAINERS_DOCKER_SOCKET_OVERRIDE = "/var/run/docker.sock";
  };

  # Wine shipped by Heroic
  home.sessionPath = [
    "${config.home.homeDirectory}/Library/Application Support/heroic/tools/wine/Wine-Staging-macOS-latest/Contents/MacOS"
  ];

  # Completions of Homebrew formulae, before compinit
  programs.zsh.initContent = lib.mkOrder 550 ''
    fpath+=(/opt/homebrew/share/zsh/site-functions)
  '';
}
