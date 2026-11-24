{ config, ... }:
{
  programs.git.settings.url."git@github.com:traefik/".insteadOf = "https://github.com/traefik/";

  # Claude Code loads every ~/.claude/rules/*.md; opencode only through `instructions`
  home.file.".claude/rules/traefik.md".source =
    config.lib.file.mkOutOfStoreSymlink "${config.home.homeDirectory}/dotfiles/config/claude/traefik.md";
  xdg.configFile."opencode/opencode.json".text = builtins.toJSON {
    "$schema" = "https://opencode.ai/config.json";
    instructions = [ "~/.claude/rules/traefik.md" ];
  };
}
