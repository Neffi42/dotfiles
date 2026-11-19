{
  config,
  lib,
  pkgs,
  ...
}:
let
  switch =
    if pkgs.stdenv.hostPlatform.isDarwin then
      ''nh darwin switch "$DOTFILES"''
    else
      ''nh home switch "$DOTFILES" -b backup'';

  fresh = pkgs.writeShellApplication {
    name = "fresh";
    runtimeInputs = [
      pkgs.git
      config.programs.nh.package
    ];
    text = ''
      bump=false
      case "''${1:-}" in
      "") ;;
      --bump) bump=true ;;
      *)
        echo "usage: fresh [--bump]" >&2
        exit 2
        ;;
      esac

      DOTFILES=''${DOTFILES:-$HOME/dotfiles}

      git -C "$DOTFILES" pull --ff-only
      if $bump; then
        nix flake update --flake "$DOTFILES"
      fi

      ${switch}

      # Only publish the new lock once it switched successfully here
      if $bump && ! git -C "$DOTFILES" diff --quiet -- flake.lock; then
        git -C "$DOTFILES" commit -m "chore(flake): update inputs" -- flake.lock
        git -C "$DOTFILES" push
      fi

      ${lib.optionalString pkgs.stdenv.hostPlatform.isLinux ''
        # shellcheck source=/dev/null
        . /etc/os-release
        case "$ID" in
        arch) yay -Syu ;;
        fedora) sudo dnf upgrade --refresh -y ;;
        debian | raspbian) sudo apt update && sudo apt upgrade -y ;;
        *) echo "fresh: no system upgrade for $ID" >&2 ;;
        esac
      ''}
      ${lib.optionalString pkgs.stdenv.hostPlatform.isDarwin ''
        brew update && brew upgrade
      ''}

      if command -v flatpak &>/dev/null; then
        flatpak update -y
      fi
    '';
  };

  completion = pkgs.writeTextDir "share/zsh/site-functions/_fresh" ''
    #compdef fresh
    _arguments '--bump[update flake inputs, then commit and push flake.lock]'
  '';
in
{
  home.packages = [
    fresh
    completion
  ];
}
