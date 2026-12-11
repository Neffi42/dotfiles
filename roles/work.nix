{ config, lib, ... }:
let
  link = path: config.lib.file.mkOutOfStoreSymlink "${config.home.homeDirectory}/dotfiles/${path}";
in
{
  programs.git.settings.url."git@github.com:traefik/".insteadOf = "https://github.com/traefik/";

  # Claude Code loads every ~/.claude/rules/*.md; opencode only through `instructions`
  home.file = {
    ".claude/rules/traefik.md".source = link "config/claude/traefik.md";

    # Personal subscription: second Claude Code config dir, without the Traefik rules
    ".claude-perso/CLAUDE.md".source = link "config/claude/CLAUDE.md";
    ".claude-perso/settings.json".source = link "config/claude/settings.json";
  }
  // lib.mapAttrs' (
    name: _:
    lib.nameValuePair ".claude-perso/skills/${name}" { source = link "config/claude/skills/${name}"; }
  ) (lib.filterAttrs (_: type: type == "directory") (builtins.readDir ../config/claude/skills));

  programs.zsh.shellAliases.claude-perso = "CLAUDE_CONFIG_DIR=$HOME/.claude-perso claude";

  # --user-data-dir, not XDG_CONFIG_HOME: the env var would leak into every tool the app spawns
  xdg.desktopEntries.claude-perso = {
    name = "Claude (perso)";
    exec = "env CLAUDE_CONFIG_DIR=${config.home.homeDirectory}/.claude-perso claude-desktop --user-data-dir=${config.xdg.dataHome}/claude-perso %U";
    icon = "com.anthropic.Claude";
    categories = [
      "Office"
      "Development"
    ];
  };

  xdg.configFile."opencode/opencode.json".text = builtins.toJSON {
    "$schema" = "https://opencode.ai/config.json";
    instructions = [ "~/.claude/rules/traefik.md" ];
  };
}
