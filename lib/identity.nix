{
  user = "neffi";
  name = "Neffi42";
  email = "me@neffi.fr";

  # ~/.ssh/id_neffi.pub of each host
  sshKeys = {
    numeroter-arch = "ssh-ed25519 AAAAC3NzaC1lZDI1NTE5AAAAIB3QVNYMreXtf2TE/2RsfsLRJko0hEh1wmJsQ9hchJoE";
    fedora-traefik-labs = "ssh-ed25519 AAAAC3NzaC1lZDI1NTE5AAAAIN+eGe6ORyNg4FgF6vPlGFGr+MgED8sGz2gJULKs6P37";
    nyx = "ssh-ed25519 AAAAC3NzaC1lZDI1NTE5AAAAIMRIgq1eK4LiQH0H0uARytbFyou/YosI84Knr0Cd8DeK";
    oliver = "ssh-ed25519 AAAAC3NzaC1lZDI1NTE5AAAAIGhSHZG5OuY5+xgG+naLWQRiDaylw+zf5qsgYYhSFNs7";
    raspberrypi = "ssh-ed25519 AAAAC3NzaC1lZDI1NTE5AAAAIDwbsxFuNuhrfdElUaRFdYz6WTK6ZcdzLp3GDvoL+wKB";
  };
}
