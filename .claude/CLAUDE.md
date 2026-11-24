# Agent Guide

Guidance for AI coding agents (Claude Code, Cursor, Copilot, etc.) working in this repository.

## What this is

Personal dotfiles as a Nix flake, cloned at `~/dotfiles`. Home Manager (standalone) on Linux hosts, nix-darwin + Home Manager on macOS. Nix owns the user environment only (CLI tools, dotfiles, user services); the distro package manager owns the system, docker and GUI apps on Linux, except Flathub apps declared with nix-flatpak (`modules/flatpak.nix`).

Applying changes (`nh home switch`, `nh darwin switch`, `fresh`) changes the live environment: don't run it automatically, build instead.

## Layout

- `flake.nix`: inputs (`nixpkgs-unstable`, `home-manager`, `plasma-manager`, `nix-darwin`, `nix-flatpak`, `ohmyzsh` and `zephyr` as non-flake zsh plugin sources) and one `homeConfigurations."neffi@<host>"` per Linux host, built by `lib.mkHome` from a list of roles; `darwinConfigurations.nyx` built by `lib.mkDarwin` (nix-darwin with the same roles as a Home Manager module).
- `lib/`: `mkHome` and `mkDarwin` helpers, `identity.nix` (git identity, SSH public key of each host).
- `roles/`: `base.nix` (every host: zsh, git, tmux, nvim, k9s, btop, nh, core CLIs), `dev.nix` (languages, LSPs, formatters, direnv, Claude Code config, `config/claude/CLAUDE.md` as global instructions of Claude Code and opencode), `desktop.nix` (font, ghostty config, zed, Codium, Plasma via plasma-manager), `work.nix` (Traefik specifics, `config/claude/traefik.md` added on top of the global instructions: `~/.claude/rules/` for Claude Code, `instructions` in `opencode.json` for opencode).
- `hosts/<host>.nix`: per-machine quirks and optional modules.
- `darwin/`: nix-darwin system config of nyx (Nix, `/etc` zsh, Touch ID sudo, `system.defaults`, Homebrew casks).
- `modules/`: `fresh.nix` (update command), `cloudsync.nix` (rclone bisync as a systemd timer or launchd agent, plus the `cloudsync` CLI), `flatpak.nix` (Flathub apps via nix-flatpak, Linux desktop hosts).
- `config/`: raw config files, referenced from the modules.

## How config files are deployed

- Home Manager module (`programs.*`) when the tool has one and the file needs nix paths or per-OS logic: zsh, git, tmux, btop, ghostty, k9s, direnv, Plasma.
- Out-of-store symlink (`config.lib.file.mkOutOfStoreSymlink` to `~/dotfiles/config/...`) for files the app writes or that are edited daily: `config/nvim`, `config/zed`, `config/codium/profiles/main`, `config/claude/*`. Edits there are live, no switch needed.
- Store file (`.source = ../config/...`) for the static rest.

## Commands

```sh
nix build --no-link '.#homeConfigurations."neffi@<host>".activationPackage'   # build without activating
nix build --no-link '.#darwinConfigurations.nyx.system'                       # same, nyx
nix fmt                                                                       # nixfmt-tree
stylua config/nvim                                                            # Lua format (config/nvim/.stylua.toml)
shellcheck config/zsh/*.zsh && shfmt -d config/zsh                            # shell checks
```

New files must be `git add`ed before nix sees them (flakes only read tracked files). Quote flake references in zsh (`#` is a glob character).

## Conventions

- Commit messages: Conventional Commits, `type(scope): description` (e.g. `feat(nvim): ...`, `fix(zsh): ...`, `chore(flake): update inputs`). Scope is the tool or directory touched.
- Nix: formatted with `nix fmt`. Prefer `pkgs.stdenv.hostPlatform.isLinux`/`isDarwin` for OS conditions.
- Lua: 2-space indent, single quotes, 100 columns, no parens on single-arg calls (`config/nvim/.stylua.toml`).
