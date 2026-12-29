{
  config,
  inputs,
  lib,
  pkgs,
  ...
}:
let
  link = path: config.lib.file.mkOutOfStoreSymlink "${config.home.homeDirectory}/dotfiles/${path}";
  # One link per skill directory, so new skills only need a git add and a switch
  skills = lib.mapAttrs' (
    name: _:
    lib.nameValuePair ".claude/skills/${name}" { source = link "config/claude/skills/${name}"; }
  ) (lib.filterAttrs (_: type: type == "directory") (builtins.readDir ../config/claude/skills));
in
{
  imports = [ inputs.hex.homeManagerModules.hex ];

  home.packages = with pkgs; [
    # Go
    delve
    go_latest
    gofumpt
    golangci-lint
    gopls
    gotestsum

    # Kubernetes
    helm-ls
    kubectx
    kubernetes-helm

    # C/C++: clangd and clang-format
    clang-tools

    # Rust: toolchains and rust-analyzer are managed by rustup
    rustup

    # Python
    ruff
    ty
    uv

    # JS/TS
    nodejs
    vtsls

    # Infra
    ansible
    opentofu
    tofu-ls

    # Claude Code worktree hooks
    jq

    # Formatters and LSPs
    mermaid-cli
    oxfmt
    tombi
    yaml-language-server
  ];

  # The flake has no Darwin package; nyx installs the Homebrew cask
  programs.hex = lib.mkIf pkgs.stdenv.hostPlatform.isLinux {
    enable = true;
    autostart = true;
  };

  programs.direnv = {
    enable = true;
    nix-direnv.enable = true;
  };

  programs.tuicr = {
    enable = true;
    settings = {
      theme_dark = "onedark";
      # Only bundled light theme with OneHalfLight syntax colors; a local theme can't embed it
      theme_light = "ayu-light";
      comment_vim = true;
      relative_line_numbers = true;
      scroll_offset = 10;
      wrap = true;
      no_update_check = true;
      comment_types = [
        {
          id = "issue";
          definition = "bug to fix: correctness, concurrency, security or compatibility";
        }
        {
          id = "suggestion";
          label = "design";
          definition = "design change to consider";
        }
        {
          id = "note";
          label = "question";
          definition = "ask for clarification";
        }
        {
          id = "nit";
          definition = "minor optional tweak";
          color = "#d19a66";
        }
      ];
      export = {
        session_header = false;
        code_context = true;
      };
    };
  };

  # Claude Code writes its settings: live links into the repo
  home.file = {
    ".claude/CLAUDE.md".source = link "config/claude/CLAUDE.md";
    ".claude/settings.json".source = link "config/claude/settings.json";
    ".claude/hooks".source = link "config/claude/hooks";
  }
  // skills;

  xdg.configFile = {
    "opencode/cli.json".source = link "config/opencode/cli.json";
    "opencode/AGENTS.md".source = link "config/claude/CLAUDE.md";
  };

  # Hex writes through the symlink, so edits from the app land in the repo
  xdg.dataFile = lib.mkIf pkgs.stdenv.hostPlatform.isLinux {
    "hex/settings.json".source = link "config/hex/settings.json";
  };
}
