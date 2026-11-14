{ config, pkgs, ... }:
let
  link = path: config.lib.file.mkOutOfStoreSymlink "${config.home.homeDirectory}/dotfiles/${path}";
in
{
  home.packages = with pkgs; [
    # Go
    delve
    go
    gofumpt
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
    ".claude/skills/brainstorm".source = link "config/claude/skills/brainstorm";
  };
}
