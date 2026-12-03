{ config, lib, ... }:
let
  link = config.lib.file.mkOutOfStoreSymlink;
  flatpakDesktopFile =
    id: "${config.home.homeDirectory}/.local/share/flatpak/exports/share/applications/${id}.desktop";

  # Pinned so the window rules keep pointing at the right desktops
  desktops = [
    "825f63bf-838b-4017-ad3b-c846719f1c3a"
    "83a86cd5-0391-4b2c-a843-a03461448909"
    "eedb8b67-6d7d-4bf5-a84f-f58d5f21be28"
    "b6c1c858-d2e6-4d8d-8ba1-6d19551e64a3"
  ];
  # Top-left corner of each output in the docked layout. KWin ignores the screen rule when placing
  # Wayland windows (opens them on the active output) but honors the position one.
  screens = {
    laptop = "0,958";
    external = "1920,0";
  };
  place = appId: desktop: screen: {
    description = "${appId} at login";
    match = {
      window-class = {
        value = appId;
        match-whole = false;
      };
      window-types = [ "normal" ];
    };
    apply = {
      desktops = builtins.elemAt desktops (desktop - 1);
      position = screens.${screen};
      maximizehoriz = true;
      maximizevert = true;
    };
  };
in
{
  imports = [
    ../modules/flatpak.nix
  ];

  programs.plasma.input.touchpads = [
    {
      name = "GXTP5400:00 27C6:0F97 Touchpad";
      vendorId = "27c6";
      productId = "0f97";
      rightClickMethod = "twoFingers";
      naturalScroll = true;
    }
  ];

  programs.plasma.configFile = {
    kwinrc.Desktops = lib.listToAttrs (
      lib.imap1 (i: id: lib.nameValuePair "Id_${toString i}" id) desktops
    );
    # Autostart owns the login layout: a restored session would start duplicates
    ksmserverrc.General.loginMode = "emptySession";
  };

  programs.plasma.window-rules = [
    (place "com.discordapp.Discord" 1 "external")
    (place "org.mozilla.firefox" 1 "laptop")
    (place "org.ferdium.Ferdium" 2 "laptop")
    (place "md.obsidian.Obsidian" 3 "laptop")
    (place "com.spotify.Client" 4 "laptop")
  ];

  # Discord and Ferdium manage their own autostart entries
  xdg.configFile = {
    "autostart/md.obsidian.Obsidian.desktop".source = link (flatpakDesktopFile "md.obsidian.Obsidian");
    "autostart/com.spotify.Client.desktop".source = link (flatpakDesktopFile "com.spotify.Client");
    "autostart/org.mozilla.firefox.desktop".source =
      link "/usr/share/applications/org.mozilla.firefox.desktop";
  };
}
