# rclone bisync of fb-quantum: <-> ~/Cloud every 5 minutes, as a systemd user timer (Linux) or a
# launchd agent (darwin), with the same `cloudsync` command to drive it on both.
{
  config,
  lib,
  pkgs,
  ...
}:
let
  name = "rclone-bisync";
  label = "org.nix-community.home.${name}";
  darwinLog = "${config.home.homeDirectory}/Library/Logs/${name}.log";

  waitForDns =
    if pkgs.stdenv.hostPlatform.isDarwin then
      "for _ in $(seq 30); do dscacheutil -q host -a name cloud.neffi.fr | grep -q ip_address && break; sleep 2; done"
    else
      "until ${pkgs.getent}/bin/getent hosts cloud.neffi.fr >/dev/null; do sleep 2; done";

  bisync = pkgs.writeShellScript name ''
    ${waitForDns}
    ${pkgs.rclone}/bin/rclone bisync fb-quantum: ${config.home.homeDirectory}/Cloud \
      --resilient --size-only --filter-from ${config.xdg.configHome}/rclone/filter-junk.txt || exit
    echo "$(date '+%Y/%m/%d %H:%M:%S') NOTICE: Bisync successful"
  '';

  cloudsync = pkgs.writeShellApplication {
    name = "cloudsync";
    text = ''
      usage() {
        echo "usage: cloudsync status|logs [-f]|run|pause|resume" >&2
        exit 2
      }

      ${
        if pkgs.stdenv.hostPlatform.isDarwin then
          ''
            target="gui/$(id -u)/${label}"
            plist="$HOME/Library/LaunchAgents/${label}.plist"
            case "''${1:-status}" in
            status)
              if launchctl print "$target" >/dev/null 2>&1; then
                launchctl print "$target" | grep -E '^\s*(state|last exit code|run interval) ='
              else
                echo "paused (agent not loaded)"
              fi
              if [[ -f ${darwinLog} ]]; then
                echo "last output: $(stat -f '%Sm' ${darwinLog})"
              fi
              ;;
            logs)
              if [[ ''${2:-} == -f ]]; then tail -f ${darwinLog}; else tail -n 50 ${darwinLog}; fi
              ;;
            run) launchctl kickstart "$target" ;;
            pause) launchctl bootout "$target" ;;
            resume) launchctl bootstrap "gui/$(id -u)" "$plist" ;;
            *) usage ;;
            esac
          ''
        else
          ''
            case "''${1:-status}" in
            status)
              systemctl --user list-timers ${name}.timer --all --no-pager
              echo
              systemctl --user status ${name}.service --no-pager --lines=0 || true
              ;;
            logs)
              if [[ ''${2:-} == -f ]]; then
                journalctl --user -u ${name}.service -f
              else
                journalctl --user -u ${name}.service -n 50 --no-pager
              fi
              ;;
            run) systemctl --user start ${name}.service ;;
            pause) systemctl --user stop ${name}.timer ;;
            resume) systemctl --user start ${name}.timer ;;
            *) usage ;;
            esac
          ''
      }
    '';
  };

  completion = pkgs.writeTextDir "share/zsh/site-functions/_cloudsync" ''
    #compdef cloudsync
    local -a cmds=(
      'status:show the schedule and last run'
      'logs:show the sync log'
      'run:sync now'
      'pause:stop the schedule'
      'resume:restart the schedule'
    )
    local -a opts=('-f:follow the log')
    if (( CURRENT == 2 )); then
      _describe command cmds
    elif (( CURRENT == 3 )) && [[ $words[2] == logs ]]; then
      _describe option opts
    fi
  '';
in
{
  home.packages = [
    cloudsync
    completion
    pkgs.rclone
  ];

  xdg.configFile."rclone/filter-junk.txt".source = ../config/rclone/filter-junk.txt;

  systemd.user = lib.mkIf pkgs.stdenv.hostPlatform.isLinux {
    services.${name} = {
      Unit = {
        Description = "rclone bisync fb-quantum";
        After = [ "network-online.target" ];
        Wants = [ "network-online.target" ];
      };
      Service = {
        Type = "oneshot";
        TimeoutStartSec = 60;
        ExecStart = "${bisync}";
      };
    };
    timers.${name} = {
      Unit.Description = "rclone bisync every 5 minutes";
      Timer = {
        OnBootSec = "30";
        OnUnitActiveSec = "5min";
      };
      Install.WantedBy = [ "timers.target" ];
    };
  };

  launchd.agents.${name} = lib.mkIf pkgs.stdenv.hostPlatform.isDarwin {
    enable = true;
    config = {
      ProgramArguments = [ "${bisync}" ];
      StartInterval = 300;
      RunAtLoad = true;
      StandardOutPath = darwinLog;
      StandardErrorPath = darwinLog;
    };
  };
}
