{
  config,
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

  programs.direnv = {
    enable = true;
    nix-direnv.enable = true;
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
}
