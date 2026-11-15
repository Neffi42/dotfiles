# Nix migration plan

Replace chezmoi + mise with a Nix flake: Home Manager (standalone) on Linux, nix-darwin + Home Manager on macOS.

## Scope

- Nix owns the user environment only (CLI tools, dotfiles, user services).
- Distro package managers (pacman/yay, dnf, apt) own the system: kernel, drivers, desktop, docker, GUI apps on Linux.
- macOS (nyx): nix-darwin also owns `system.defaults`, Touch ID for sudo, Homebrew casks (`onActivation.cleanup = "none"`, casks migrated one by one by hand) and Nix itself.

## Nix

- Upstream Nix via [NixOS/experimental-nix-installer](https://github.com/NixOS/experimental-nix-installer) on every host (uninstall: `/nix/nix-installer uninstall`).
- Flake inputs: `nixpkgs-unstable`, `home-manager` (master), then `nix-darwin` (master) and `plasma-manager` when their phase starts, all with `inputs.nixpkgs.follows = "nixpkgs"`. No flake-parts / flake-utils.
- [nh](https://github.com/nix-community/nh) as front end (`nh home switch`, `nh darwin switch`, `nh clean`), `NH_FLAKE=~/dotfiles`.

## Repo

- Same repo and remote (`code.neffi.fr/Neffi42/dotfiles`), stays public: nothing secret in it.
- Old setup frozen as branch `chezmoi-mise` + annotated tag `chezmoi-final`.
- Nix version developed on branch `nix` (worktree at `~/dotfiles`) until numeroter-arch is fully migrated, then merged into `main`. Reason: during phase A chezmoi on this machine reads `~/.local/share/chezmoi`, and other machines' `fresh` pulls `main`.
- Cloned to `~/dotfiles`.

```
flake.nix  flake.lock
lib/       identity.nix (name, email, per-host SSH pubkeys), mkHome / mkDarwin helpers
roles/     base.nix dev.nix desktop.nix work.nix
modules/   cloudsync.nix, nh-clean.nix, fresh.nix
darwin/    nyx system config (defaults, homebrew, touchid)
hosts/     numeroter-arch.nix fedora-traefik-labs.nix nyx.nix oliver.nix raspberrypi.nix
pkgs/      packages missing from nixpkgs
config/    nvim/ zed/ claude/ codium/ (out-of-store) + static files
```

## Hosts

| Host | System | Roles | Extras |
|---|---|---|---|
| numeroter-arch | x86_64-linux (Arch, KDE) | base, dev, desktop, work | cloudsync, Plasma |
| fedora-traefik-labs | x86_64-linux (Fedora, KDE) | base, dev, desktop, work | cloudsync, Plasma, touchpad |
| nyx | aarch64-darwin | base, dev, desktop, work | cloudsync, colima, wine PATH |
| oliver | x86_64-linux (Debian) | base | managed `authorized_keys` |
| raspberrypi | aarch64-linux (Debian) | base | managed `authorized_keys` |

## Roles

- **base**: zsh (HM plugins from nixpkgs, p10k kept, aliases/functions/options as sourced files), git, nvim (+ `tree-sitter` CLI; C compiler from the distro, a nix gcc on PATH would shadow the system one for cgo builds), tmux (resurrect + continuum from nixpkgs), fzf, lazygit, btop, k9s, kubectl, flux, gh, nh, Lua/shell/Nix tooling (lua-language-server, stylua, shellcheck, shfmt, nixd, nixfmt).
- **dev**: current `dev.toml` set, rustup (toolchains and rust-analyzer via rustup), uv, ruff, ansible, direnv + nix-direnv.
- **desktop**: JetBrains Mono Nerd Font, ghostty config (`package = null`), zed / Codium / `.claude` (out-of-store), plasma-manager on Linux (`overrideConfig = false`), casks on darwin.
- **work**: `url."git@github.com:traefik/".insteadOf`.

## How config files are materialised

- **HM native module**: anything that was a template or needs nix paths: git, zsh, tmux, btop, ghostty, k9s, lazygit, fzf, direnv, systemd/launchd units, plasma-manager.
- **Out-of-store symlink** (`mkOutOfStoreSymlink`): app-written or edited daily: nvim (vim.pack writes its lockfile), zed, `.claude`, Codium.
- **Store file**: static rest: `.clang-format`, `.ideavimrc`, `.vimrc`, `rclone/filter-junk.txt`.
- Not deployed: `dot_stylua.toml` (lives in the nvim dir), `.editorconfig`, README, AGENTS.md.

## Decisions

- Identity: single git identity (`Neffi42`, `me@neffi.fr`) everywhere; `includeIf` + `perso.gitconfig` dropped.
- SSH: one key per host, same filename `~/.ssh/id_neffi` everywhere. All public keys in `lib/identity.nix`; generates `allowed_signers` and, on servers, `authorized_keys` (copied by `home.activation`, not symlinked: sshd StrictModes rejects `/nix/store`).
- nvim: miser.nvim replaced by nvim-lspconfig (`vim.lsp.enable` gated on `executable()`) + conform.nvim (format-on-save toggle kept).
- Codium: tool paths `~/.nix-profile/bin/*`.
- rclone bisync: one module emitting `systemd.user` (Linux) / `launchd.agents` (darwin), plus a `cloudsync status|logs|run|pause|resume` CLI identical on every host.
- Updates: `fresh` = pull + `nh` switch + distro upgrade + flatpak. `fresh --bump` = same, plus `nix flake update`, commit and push if the switch succeeds. Weekly scheduled `nh clean`.
- Theming: per app, no stylix (single polarity, breaks system light/dark switching).
- Prompt: keep p10k for now (limited support upstream; starship later maybe).
- Claude Code: keep native installer (self-updates); nix only manages `~/.claude`.
- Login shell: distro zsh. Debian prerequisites before first switch: `apt install zsh gcc`.
- Dropped: mise, chezmoi, antidote, tpack, `generate_zsh_completions`, `local.zsh`, 42 school branches, `perso.gitconfig`, opencode, pyright, copilot, Nextcloud AppImage, `brightness_control.sh`, macbook-air-clara-t.

## Migration

1. numeroter-arch (done)
   - Phase A: Nix + Home Manager with packages only; chezmoi still owns dotfiles; mise activation removed from zsh when nix is present. Validate toolset, `GOTOOLCHAIN`, nvim LSPs and conform on real work.
   - Phase B: HM takes over dotfiles (`-b backup` to surface collisions), `chezmoi purge`, rewrite README + AGENTS.md, merge `nix` into `main`.
2. oliver (done), then raspberrypi (done)
3. fedora-traefik-labs (done)
4. nyx (`system.defaults` refined later on the machine)

Order changed during the migration: servers before fedora-traefik-labs and nyx.

Per-machine cleanup after switching: `mise implode` (leaves `~/.config/mise`, remove it by hand), remove `~/.local/share/chezmoi`, `~/.config/chezmoi`, `~/.local/bin/chezmoi`, antidote data, `~/.tmux/plugins`, the HM `*.backup` files.

## To verify during implementation

- nixpkgs `go` default `GOTOOLCHAIN` (set `auto` if `local`).
- nixpkgs availability: oxfmt, tofu-ls, tombi, ty, helm-ls, gotestsum, mermaid-cli (darwin); clang-format via `clang-tools`. Package missing ones in `pkgs/`.
- k9s with a read-only `config.yaml` (fallback: out-of-store symlink).
- HM launchd label format (for `cloudsync`).

## Bootstrap (per host)

```sh
curl -sSfL https://artifacts.nixos.org/nix-installer | sh -s -- install --enable-flakes
git clone https://code.neffi.fr/Neffi42/dotfiles.git ~/dotfiles
# Linux
nix run home-manager/master -- switch --flake ~/dotfiles#neffi@<host>
# macOS
sudo nix run nix-darwin/master#darwin-rebuild -- switch --flake ~/dotfiles#nyx
```
