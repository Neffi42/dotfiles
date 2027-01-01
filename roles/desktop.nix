{
  config,
  lib,
  pkgs,
  inputs,
  ...
}:
let
  link = path: config.lib.file.mkOutOfStoreSymlink "${config.home.homeDirectory}/dotfiles/${path}";

  panelLaunchers = [
    "applications:systemsettings.desktop"
    "applications:org.kde.discover.desktop"
    "preferred://filemanager"
    "preferred://browser"
    "applications:com.mitchellh.ghostty.desktop"
    "applications:dev.zed.Zed.desktop"
    "applications:com.anthropic.Claude.desktop"
    "applications:ai.opencode.desktop.desktop"
    "applications:md.obsidian.Obsidian.desktop"
    "applications:org.ferdium.Ferdium.desktop"
    "applications:com.discordapp.Discord.desktop"
    "applications:com.spotify.Client.desktop"
  ];

  iconTasks = {
    iconTasks = {
      launchers = panelLaunchers;
      behavior.showTasks.onlyInCurrentDesktop = false;
    };
  };

  pager = {
    pager = {
      general.selectingCurrentVirtualDesktop = "showDesktop";
    };
  };

  systemTray = {
    systemTray.items = {
      extra = [
        "org.kde.kdeconnect"
        "org.kde.plasma.vault"
        "org.kde.kscreen"
        "org.kde.plasma.battery"
        "org.kde.plasma.bluetooth"
        "org.kde.plasma.brightness"
        "org.kde.plasma.cameraindicator"
        "org.kde.plasma.clipboard"
        "org.kde.plasma.devicenotifier"
        "org.kde.plasma.keyboardindicator"
        "org.kde.plasma.keyboardlayout"
        "org.kde.plasma.manage-inputmethod"
        "org.kde.plasma.mediacontroller"
        "org.kde.plasma.networkmanagement"
        "org.kde.plasma.notifications"
        "org.kde.plasma.printmanager"
        "org.kde.plasma.volume"
        "org.kde.plasma.weather"
        "org.kde.plasma.dwellclicker"
      ];
    };
  };

  digitalClock = {
    digitalClock = {
      calendar.plugins = [
        "holidaysevents"
        "pimevents"
      ];
    };
  };

  classicPanel = {
    screen = "all";
    location = "bottom";
    height = 46;
    lengthMode = "fill";
    alignment = "center";
    floating = true;
    hiding = "dodgewindows";
    opacity = "adaptive";
    widgets = [
      "org.kde.plasma.kickoff"
      pager
      iconTasks
      "org.kde.plasma.marginsseparator"
      systemTray
      digitalClock
      "org.kde.plasma.showdesktop"
    ];
  };

  macosPanels = [
    {
      screen = "all";
      location = "top";
      height = 30;
      lengthMode = "fill";
      alignment = "center";
      floating = false;
      hiding = "normalpanel";
      opacity = "adaptive";
      widgets = [
        "org.kde.plasma.kickoff"
        pager
        {
          panelSpacer = {
            expanding = true;
          };
        }
        systemTray
        digitalClock
        "org.kde.plasma.showdesktop"
      ];
    }
    {
      screen = "all";
      location = "bottom";
      height = 64;
      lengthMode = "fit";
      alignment = "center";
      floating = true;
      hiding = "dodgewindows";
      opacity = "adaptive";
      widgets = [ iconTasks ];
    }
  ];

  # Zed doesn't record UI-installed extensions in settings: add them to auto_install_extensions
  zed-ext-sync = pkgs.writeShellApplication {
    name = "zed-ext-sync";
    runtimeInputs = [
      pkgs.gnused
      pkgs.gnugrep
    ];
    text = ''
      settings=''${DOTFILES:-$HOME/dotfiles}/config/zed/settings.json
      installed=${
        if pkgs.stdenv.hostPlatform.isDarwin then
          ''"$HOME/Library/Application Support/Zed/extensions/installed"''
        else
          ''"''${XDG_DATA_HOME:-$HOME/.local/share}/zed/extensions/installed"''
      }
      [[ -d $installed ]] || exit 0

      # Listed ids, true or false: a false entry means unwanted, never re-add it
      listed=$(sed -n '/"auto_install_extensions": {/,/}/s/^ *"\([^"]*\)": *\(true\|false\).*/\1/p' "$settings")

      for dir in "$installed"/*/; do
        ext=$(basename "$dir")
        grep -qxF "$ext" <<<"$listed" && continue
        sed -i "/\"auto_install_extensions\": {/a\\    \"$ext\": true," "$settings"
        echo "zed-ext-sync: added $ext"
      done
    '';
  };
in
{
  imports = [ inputs.plasma-manager.homeModules.plasma-manager ];

  options = {
    plasmaLayout = lib.mkOption {
      type = lib.types.enum [
        "classic"
        "macos"
      ];
      default = "classic";
      description = "KDE Plasma panel layout.";
    };
  };

  config = {
    home.packages = [
      pkgs.nerd-fonts.jetbrains-mono
      zed-ext-sync
    ]
    ++ lib.optionals pkgs.stdenv.hostPlatform.isLinux [
      # plasma-manager panel script calls qdbus; Fedora ships qdbus-qt6 only
      pkgs.kdePackages.qttools
    ];
    fonts.fontconfig.enable = pkgs.stdenv.hostPlatform.isLinux;

    # Once per boot, like the old `chezmoi re-add` hook
    programs.zsh.initContent = ''
      if [[ ! -f /tmp/zed-ext-sync-$USER ]]; then
      	touch /tmp/zed-ext-sync-$USER
      	zed-ext-sync &>/dev/null &!
      fi
    '';

    # GUI apps come from the distro (Linux) or Homebrew casks (darwin): config only
    programs.ghostty = {
      enable = true;
      package = null;
      installBatSyntax = false;
      systemd.enable = false;
      settings = {
        clipboard-read = "allow";
        clipboard-write = "deny";
        shell-integration-features = "sudo,ssh-env";
        mouse-hide-while-typing = true;
        theme = "dark:Atom One Dark,light:Atom One Light";
        bold-color = "bright";
        window-width = 140;
        window-height = 40;
        bell-features = "attention,title";
        keybind = [
          # Tabs (tmux "windows")
          "ctrl+a>c=new_tab"
          "ctrl+a>n=next_tab"
          "ctrl+a>p=previous_tab"
          "ctrl+a>x=close_surface"
          # Splits (tmux "panes")
          "ctrl+a>v=new_split:right"
          "ctrl+a>s=new_split:down"
          # Focus pane, vim-style
          "ctrl+a>h=goto_split:left"
          "ctrl+a>j=goto_split:down"
          "ctrl+a>k=goto_split:up"
          "ctrl+a>l=goto_split:right"
          # Focus pane, arrow keys
          "ctrl+a>left=goto_split:left"
          "ctrl+a>down=goto_split:down"
          "ctrl+a>up=goto_split:up"
          "ctrl+a>right=goto_split:right"
          # Resize pane, Shift + vim direction (10-cell steps)
          "ctrl+a>shift+h=resize_split:left,10"
          "ctrl+a>shift+j=resize_split:down,10"
          "ctrl+a>shift+k=resize_split:up,10"
          "ctrl+a>shift+l=resize_split:right,10"
          # Send ^W to delete a word, like the Zed and Codium terminals
          "ctrl+backspace=text:\\x17"
          # Unbound defaults
          "ctrl+enter=unbind"
        ];
      }
      // lib.optionalAttrs pkgs.stdenv.hostPlatform.isDarwin {
        macos-option-as-alt = "left";
        window-colorspace = "display-p3";
        font-thicken = true;
      };
    };

    # Zed rewrites its files by atomic rename: link the whole directory, not single files
    xdg.configFile."zed".source = link "config/zed";
    # Written by the Codium sync-settings extension
    xdg.configFile."codium/profiles/main".source = link "config/codium/profiles/main";

    programs.plasma = lib.mkIf pkgs.stdenv.hostPlatform.isLinux {
      enable = true;
      panels = if config.plasmaLayout == "macos" then macosPanels else [ classicPanel ];
      input.keyboard = {
        repeatDelay = 200;
        repeatRate = 50;
      };
      shortcuts = {
        kwin."Window Fullscreen" = "Meta+F";
        "services/org.kde.konsole.desktop"."_launch" = "none";
      };
      configFile = {
        kwinrc = {
          NightColor = {
            Active = true;
            NightTemperature = 3700;
          };
          Windows.PerOutputVirtualDesktops = true;
          Desktops = {
            Number = 4;
            Rows = 1;
          };
          TabBox.DesktopMode = 0;
          ScreenEdges.RemainActiveOnFullscreen = true;
        };
        kdeglobals = {
          General = {
            TerminalApplication = "/usr/bin/ghostty --gtk-single-instance=true";
            TerminalService = "com.mitchellh.ghostty.desktop";
          };
          KDE = {
            AutomaticLookAndFeel = true;
            DefaultLightLookAndFeel = "org.kde.breeze.desktop";
            DefaultDarkLookAndFeel = "org.kde.breezedark.desktop";
          };
        };
        plasma-localerc.Formats = {
          LANG = "en_US.UTF-8";
        }
        // lib.genAttrs (map (c: "LC_${c}") [
          "ADDRESS"
          "MEASUREMENT"
          "MONETARY"
          "PAPER"
          "TELEPHONE"
          "TIME"
        ]) (_: "fr_FR.UTF-8");
      };
    };

    # A switch swaps the ~/.nix-profile symlink, which KDE's directory watch misses: new desktop entries stay out of the launcher
    # Activation PATH holds only nix tools: kbuildsycoca6 drops every entry whose TryExec is not on PATH (ghostty, nvim)
    home.activation.kbuildsycoca = lib.mkIf pkgs.stdenv.hostPlatform.isLinux (
      lib.hm.dag.entryAfter [ "installPackages" ] ''
        if [[ -x /usr/bin/kbuildsycoca6 ]]; then
          PATH="${config.home.profileDirectory}/bin:/usr/local/bin:/usr/bin:$PATH" run /usr/bin/kbuildsycoca6
        fi
      ''
    );
  };
}
