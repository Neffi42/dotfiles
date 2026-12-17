{
  config,
  lib,
  pkgs,
  inputs,
  identity,
  ...
}:
let
  dotfiles = "${config.home.homeDirectory}/dotfiles";
  zshPlugin = name: src: file: { inherit name src file; };
in
{
  imports = [ ../modules/fresh.nix ];

  home = {
    username = identity.user;
    homeDirectory =
      if pkgs.stdenv.hostPlatform.isDarwin then "/Users/${identity.user}" else "/home/${identity.user}";
    stateVersion = "26.11";

    packages = with pkgs; [
      btop
      fluxcd
      fzf
      gh
      k9s
      kubectl
      lazygit
      vim
      neovim
      tmux
      # nvim-treesitter compiles parsers with the tree-sitter CLI and the distro's C compiler
      tree-sitter
      zsh-completions

      # Tooling for this repo
      lua-language-server
      nixd
      nixfmt
      shellcheck
      shfmt
      stylua
    ];

    sessionVariables = {
      DOTFILES = dotfiles;
      PAGER = "less -FRX";
      VISUAL = "nvim";
      EDITOR = "nvim";
      NVIM_HOME = "${config.xdg.configHome}/nvim";
      GOPATH = "${config.xdg.dataHome}/go";
      GOBIN = "${config.xdg.dataHome}/go/bin";
    };

    sessionPath = [
      "$HOME/.local/bin"
      "$GOBIN"
      # cargo install
      "$HOME/.cargo/bin"
      "$HOME/.opencode/bin"
    ];
  };

  programs.home-manager.enable = true;
  targets.genericLinux.enable = pkgs.stdenv.hostPlatform.isLinux;
  targets.genericLinux.gpu.enable = false;
  xdg.enable = true;

  programs.nh = {
    enable = true;
    flake = dotfiles;
    # On darwin, nix-darwin cleans all profiles (darwin/default.nix)
    clean = {
      enable = pkgs.stdenv.hostPlatform.isLinux;
      dates = "weekly";
      extraArgs = "--keep 5 --keep-since 7d";
    };
  };

  # Missed runs fire at boot, before the session adds nix to the manager's PATH
  systemd.user.services.nh-clean = lib.mkIf pkgs.stdenv.hostPlatform.isLinux {
    Service.Environment = "PATH=/nix/var/nix/profiles/default/bin";
  };

  # zsh -------------------------------------------------------------------

  programs.zsh = {
    enable = true;
    dotDir = "${config.xdg.configHome}/zsh";

    history = {
      path = "${config.xdg.cacheHome}/zsh/.zsh_history";
      size = 10000;
      save = 10000;
      extended = true;
      expireDuplicatesFirst = true;
      findNoDups = true;
      ignoreAllDups = true;
      ignoreDups = true;
      ignoreSpace = false;
      saveNoDups = true;
      share = true;
    };

    completionInit = ''
      zmodload zsh/complist
      autoload -Uz compinit && compinit
      autoload -Uz bashcompinit && bashcompinit
    '';

    autosuggestion.enable = true;
    syntaxHighlighting.enable = true;

    # Same order as the former antidote plugin list
    plugins = [
      (zshPlugin "zephyr-utility" "${inputs.zephyr}" "plugins/utility/utility.plugin.zsh")
      (zshPlugin "zephyr-directory" "${inputs.zephyr}" "plugins/directory/directory.plugin.zsh")
      (zshPlugin "zephyr-color" "${inputs.zephyr}" "plugins/color/color.plugin.zsh")
      (zshPlugin "omz-key-bindings" "${inputs.ohmyzsh}/lib" "key-bindings.zsh")
      (zshPlugin "omz-colored-man-pages" "${inputs.ohmyzsh}/plugins/colored-man-pages"
        "colored-man-pages.plugin.zsh"
      )
      (zshPlugin "zsh-vi-mode" "${pkgs.zsh-vi-mode}/share/zsh-vi-mode" "zsh-vi-mode.plugin.zsh")
      (zshPlugin "omz-magic-enter" "${inputs.ohmyzsh}/plugins/magic-enter" "magic-enter.plugin.zsh")
      (zshPlugin "powerlevel10k" "${pkgs.zsh-powerlevel10k}/share/zsh-powerlevel10k"
        "powerlevel10k.zsh-theme"
      )
    ];

    envExtra = ''
      export KEYTIMEOUT=1
      [[ -f "$HOME/.kube/config" ]] && export KUBECONFIG="$HOME/.kube/config"
    '';

    initContent = lib.mkMerge [
      (lib.mkOrder 100 ''
        if [[ -v ZSH_DEBUGRC ]]; then
        	zmodload zsh/zprof
        fi

        # Auto-launch tmux (opt-in: touch ~/.auto_tmux). Must run before p10k instant prompt.
        # Each terminal gets its own numbered scratch session, destroyed once no client is attached to it.
        if [[ -f $HOME/.auto_tmux && -o interactive && -z $TMUX && -z $NVIM && -z $INSIDE_EMACS
        	&& $TERM_PROGRAM != vscode ]] && command -v tmux &>/dev/null; then
        	tmux new-session \; set-option destroy-unattached on && exit
        fi

        # p10k instant prompt
        if [[ -r "${config.xdg.cacheHome}/p10k-instant-prompt-''${(%):-%n}.zsh" ]]; then
        	source "${config.xdg.cacheHome}/p10k-instant-prompt-''${(%):-%n}.zsh"
        fi
      '')
      (lib.mkOrder 500 ''
        source ${../config/zsh/functions.zsh}
        source ${../config/zsh/aliases.zsh}
      '')
      ''
        source ${../config/zsh/options.zsh}
        source ${../config/zsh/completions.zsh}
        source ${../config/zsh/p10k.zsh}
      ''
      (lib.mkAfter ''
        if [[ -v ZSH_DEBUGRC ]]; then
        	zprof
        fi
      '')
    ];
  };

  # git -------------------------------------------------------------------

  programs.git = {
    enable = true;
    lfs.enable = true;
    signing = {
      format = "ssh";
      key = "${config.home.homeDirectory}/.ssh/id_neffi.pub";
      signByDefault = true;
    };
    ignores = [
      ".DS_Store"
      "**/.claude/settings.local.json"
      "**/.claude/.cc-writes/"
    ];
    settings = {
      user = {
        inherit (identity) name email;
      };
      init.defaultBranch = "main";
      core.editor = "vim";
      push.autosetupremote = true;
      pull.ff = "only";
      fetch.prune = true;
      color.ui = "auto";
      gpg.ssh.allowedSignersFile = "${config.xdg.configHome}/git/allowed_signers";
    };
  };

  xdg.configFile."git/allowed_signers".text = lib.concatMapStrings (
    key: "${identity.email} ${key}\n"
  ) (lib.attrValues identity.sshKeys);

  # tmux ------------------------------------------------------------------

  programs.tmux = {
    enable = true;
    sensibleOnTop = false;
    terminal = "tmux-256color";
    shell = "/bin/zsh";
    baseIndex = 1;
    keyMode = "vi";
    mouse = true;
    focusEvents = true;
    aggressiveResize = true;
    clock24 = true;
    escapeTime = 10;
    historyLimit = 50000;
    # Plugins are loaded last, by hand: continuum hooks into status-right, which the HM plugin
    # option would load before our own status-right
    extraConfig = ''
      ${builtins.readFile ../config/tmux/tmux.conf}

      # Plugins
      set -g @continuum-restore 'on'
      # Don't save numbered (scratch) sessions, only named ones (e.g. wt sessions)
      set -g @resurrect-hook-post-save-layout '${pkgs.writeShellScript "resurrect-skip-numbered" (builtins.readFile ../config/tmux/resurrect-skip-numbered.sh)}'
      run-shell ${pkgs.tmuxPlugins.resurrect.rtp}
      run-shell ${pkgs.tmuxPlugins.continuum.rtp}
    '';
  };

  systemd.user.services.tmux = lib.mkIf pkgs.stdenv.hostPlatform.isLinux {
    Unit = {
      Description = "tmux server";
      Documentation = "man:tmux(1)";
    };
    Service = {
      Type = "forking";
      # zsh -c sources .zshenv, so the server and its panes get the full session environment.
      # exit-empty off keeps the server alive with no sessions until terminals attach.
      ExecStart = "/bin/zsh -c 'exec ${pkgs.tmux}/bin/tmux start-server \";\" set-option -s exit-empty off'";
      ExecStop = [
        "${pkgs.tmuxPlugins.resurrect}/share/tmux-plugins/resurrect/scripts/save.sh quiet"
        "${pkgs.tmux}/bin/tmux kill-server"
      ];
      KillMode = "control-group";
    };
  };

  # Other tools -----------------------------------------------------------

  programs.btop = {
    enable = true;
    settings = {
      color_theme = "TTY";
      vim_keys = true;
    };
  };

  programs.k9s = {
    enable = true;
    settings.k9s = {
      liveViewAutoRefresh = false;
      screenDumpDir = "${config.xdg.stateHome}/k9s/screen-dumps";
      refreshRate = 2;
      apiServerTimeout = "2m0s";
      maxConnRetry = 5;
      readOnly = false;
      noExitOnCtrlC = false;
      portForwardAddress = "localhost";
      ui = {
        enableMouse = false;
        headless = false;
        logoless = false;
        crumbsless = false;
        splashless = false;
        reactive = false;
        noIcons = false;
        invert = false;
        defaultsToFullScreen = false;
        useFullGVRTitle = false;
        skin = "transparent";
      };
      skipLatestRevCheck = false;
      disablePodCounting = false;
      shellPod = {
        image = "busybox:1.37.0";
        namespace = "default";
        limits = {
          cpu = "100m";
          memory = "100Mi";
        };
      };
      imageScans = {
        enable = false;
        exclusions = {
          namespaces = [ ];
          labels = { };
        };
      };
      logger = {
        tail = 100;
        buffer = 5000;
        sinceSeconds = -1;
        textWrap = true;
        disableAutoscroll = false;
        columnLock = false;
        showTime = false;
      };
      thresholds = {
        cpu = {
          critical = 90;
          warn = 70;
        };
        memory = {
          critical = 90;
          warn = 70;
        };
      };
      defaultView = "";
    };
    aliases = {
      dp = "deployments";
      sec = "v1/secrets";
      jo = "jobs";
      cr = "clusterroles";
      crb = "clusterrolebindings";
      ro = "roles";
      rb = "rolebindings";
      np = "networkpolicies";
    };
    skins.transparent = ../config/k9s/skins/transparent.yaml;
  };

  # nvim config is edited live and vim.pack writes its lockfile next to it
  xdg.configFile."nvim".source = config.lib.file.mkOutOfStoreSymlink "${dotfiles}/config/nvim";

  home.file = {
    ".vimrc".source = ../config/vim/vimrc;
    ".ideavimrc".source = ../config/vim/ideavimrc;
    ".clang-format".source = ../config/clang-format;
    ".stylua.toml".source = ../stylua.toml;
  };
}
