{
  lib,
  pkgs,
  identity,
  ...
}:
let
  authorizedKeys = pkgs.writeText "authorized_keys" (
    lib.concatStrings (
      lib.mapAttrsToList (host: key: "${key} ${identity.user}@${host}\n") identity.sshKeys
    )
  );
in
{
  # Copied, not linked: sshd StrictModes rejects a keys file in the group-writable /nix/store
  home.activation.authorizedKeys = lib.hm.dag.entryAfter [ "writeBoundary" ] ''
    run install -d -m 700 "$HOME/.ssh"
    run install -m 600 ${authorizedKeys} "$HOME/.ssh/authorized_keys"
  '';
}
