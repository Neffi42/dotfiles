{ ... }:
{
  imports = [
    ../modules/cloudsync.nix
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
}
