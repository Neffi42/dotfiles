# nix-darwin system configuration of nyx: Nix itself, shell environment, macOS defaults, Homebrew
{ lib, identity, ... }:
let
  home = "/Users/${identity.user}";
in
{
  system.stateVersion = 6;
  system.primaryUser = identity.user;
  users.users.${identity.user}.home = home;
  # nh darwin switch picks the configuration by hostname
  networking.hostName = "nyx";
  networking.wakeOnLan.enable = true;

  nix.settings.experimental-features = [
    "nix-command"
    "flakes"
  ];

  # nh clean all needs root for the system generations: replaces the Home Manager user job
  programs.nh = {
    enable = true;
    flake = "${home}/dotfiles";
    clean = {
      enable = true;
      extraArgs = "--keep 5 --keep-since 7d";
    };
  };

  # /etc/zshenv puts nix on PATH; compinit and the prompt come from Home Manager
  programs.zsh = {
    enable = true;
    enableCompletion = false;
    enableBashCompletion = false;
    promptInit = "";
  };

  # Homebrew after nix, so formulae don't shadow nix packages
  environment.systemPath = lib.mkOrder 1100 [
    "/opt/homebrew/bin"
    "/opt/homebrew/sbin"
  ];

  security.pam.services.sudo_local = {
    touchIdAuth = true;
    # Touch ID inside tmux
    reattach = true;
  };

  system.defaults = {
    NSGlobalDomain = {
      ApplePressAndHoldEnabled = false;
      InitialKeyRepeat = 25;
      KeyRepeat = 2;
      "com.apple.swipescrolldirection" = true;
    };
    dock = {
      autohide = true;
      show-recents = false;
      tilesize = 62;
    };
    # Window tiling is left to Rectangle
    WindowManager = {
      EnableTiledWindowMargins = false;
      EnableTilingByEdgeDrag = false;
      EnableTilingOptionAccelerator = false;
      EnableTopTilingByEdgeDrag = false;
    };
  };

  # Casks are migrated here one by one; cleanup = "none" leaves the undeclared ones alone
  homebrew = {
    enable = true;
    onActivation.cleanup = "none";
    casks = [
      "anomalyco/tap/hex"
      "ghostty"
      "obsidian"
      "opencloud"
      "rectangle"
      "vscodium"
      "zed"
    ];
  };
}
