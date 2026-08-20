# Agent Guide

Guidance for AI coding agents (Claude Code, Cursor, Copilot, etc.) working in this repository.

## What this is

Personal dotfiles managed with [chezmoi](https://www.chezmoi.io/), source repo at `~/.local/share/chezmoi`. Files here are chezmoi *source* representations, not the live dotfiles — they get rendered/copied into `$HOME` (e.g. by a separate `chezmoi apply` run, not something to do automatically here).

## chezmoi naming conventions (read before creating/renaming any file)

chezmoi source names map to target dotfiles via prefixes/suffixes — get this wrong and the file lands in the wrong place or with the wrong permissions:

- `dot_foo` → `.foo` in `$HOME`.
- `private_foo` → `.foo`/`foo` with mode 0600/0700 (e.g. `dot_config/private_jj`, `dot_config/private_k9s` contain machine-specific or sensitive config).
- `empty_foo` → creates an empty file (e.g. `dot_config/codium/profiles/main/empty_dot_gitkeep`).
- `*.tmpl` → Go template, rendered through chezmoi's template engine before being written (variables come from `.chezmoi.toml.tmpl`'s prompts: `.name`, `.email`, `.sshkey`, plus builtins like `.chezmoi.os`, `.chezmoi.fqdnHostname`).
- Directory names follow the same prefix rules as files (`dot_config` → `.config`).

So `dot_config/zsh/dot_zshrc` → `~/.config/zsh/.zshrc`, `dot_config/private_jj/config.toml.tmpl` → `~/.config/jj/config.toml` (rendered, mode 0600).

`.chezmoiignore` controls what's excluded per-machine/OS (uses the same template syntax — e.g. fish completions only on non-Windows, `dev.toml` mise config only on hosts matching `oliver`/`raspberrypi`, lockfiles and local zsh state never managed).

`.chezmoi.toml.tmpl` prompts once (`promptStringOnce`) for `name`, `email`, `sshkey` and exposes them as template data to every `.tmpl` file.

## Common commands

```sh
chezmoi diff                 # preview what would change in $HOME
chezmoi apply                # apply source state to $HOME
chezmoi apply -v             # verbose, shows exactly what changed
chezmoi cd                   # cd into the source dir (chezmoi's own shell)
chezmoi execute-template < file.tmpl   # render a template to check output
stylua dot_config/nvim       # format Lua (config: dot_stylua.toml, also symlinked as dot_config/nvim/dot_stylua.toml)
shellcheck dot_config/zsh/*.zsh dot_config/zsh/dot_zshrc
shfmt -d dot_config/zsh      # shell format check (.editorconfig sets shfmt style for zsh dir)
```

There is no build/test suite or CI in this repo. Validate changes by running `chezmoi diff`/`chezmoi apply` and by sourcing/loading the affected tool (nvim, zsh, etc.) directly.

Tool versions are pinned via [mise](https://mise.jdx.dev/): root `dot_config/mise/config.toml` for global tools, plus per-directory `mise.toml` files (`dot_config/nvim/mise.toml`, `dot_config/zsh/mise.toml`) scoping dev tools (lua-language-server/stylua for nvim work, shellcheck/shfmt for zsh work) to when you're working in that subtree.

## Structure

- `dot_config/nvim/` — Neovim config. Entry point `init.lua` → `lua/config/init.lua`, which requires `options`, `plugins`, `keymaps`, `autocmds`, then sets up `config.utils.pack`. Plugins use Neovim's native `vim.pack.add` (declared in `lua/config/plugins/init.lua`), **not** lazy.nvim/packer. Individual plugin configs live one-per-file in `lua/config/plugins/*.lua` and are auto-`require`d by iterating `nvim_get_runtime_file('lua/config/plugins/*.lua')` — dropping a new `foo.lua` there is enough to load it, no registration step needed. Most plugins are from the `mini.nvim` family (`mini-*.lua` files configure individual mini modules). Formatting/LSP wiring goes through `miser.nvim` (`plugins/miser.lua`), which maps registry keys (often mise/mason-style tool ids) to LSP names and formatter commands.
- `dot_config/zsh/` — zsh config, `ZDOTDIR`-rooted (see `dot_zshenv.tmpl` at repo root, which sets `ZDOTDIR` and sources `$ZDOTDIR/.zshenv`). `dot_zshrc` sources, in order: `functions.zsh`, `options.zsh`, `aliases.zsh` (template), `antidote.zsh` (plugin manager, plugin list in `dot_zsh_plugins.txt`), `completions.zsh`, then powerlevel10k (`dot_p10k.zsh` + any `dot_p10k.d/*.zsh` segments, e.g. `jj.zsh` for a Jujutsu prompt segment). `local.zsh` is machine-local and chezmoi-ignored.
- `dot_config/git/`, `dot_config/private_jj/` — git and Jujutsu config. Root `dot_gitconfig.tmpl` conditionally includes `perso.gitconfig` for paths under `~/perso/`, `~/Dev/`, and this chezmoi source dir itself. jj config mirrors this with its own `conf.d/perso.toml`.
- `dot_config/private_k9s/`, `dot_config/ghostty/`, `dot_config/doom/`, `dot_config/btop/`, `dot_config/codium/` — per-tool config, generally flat; check each for a `.tmpl` before editing if it looks like it should differ per-machine.
- `dot_claude/` — Claude Code's own global config, managed through this repo: `dot_claude/CLAUDE.md` deploys to `~/.claude/CLAUDE.md` (the global instructions shown to every Claude Code session — editing it here changes Claude's own behavior everywhere), `dot_claude/settings.json` deploys to `~/.claude/settings.json`. This project-level guide (`.claude/CLAUDE.md`, symlinked from `./AGENTS.md`) is separate from that — it's scoped to this repo only.

## Conventions

- Commit messages: Conventional Commits style, `type(scope): description` (e.g. `feat(nvim): change to kanagawa`, `chore(zsh): cleanup in plugins`, `fix(zsh): correct zshenv sourcing`). Scope is usually the tool/directory touched.
- Lua: 2-space indent, single quotes preferred, 100 col width, no parens on single-arg calls — enforced by `dot_stylua.toml`.
