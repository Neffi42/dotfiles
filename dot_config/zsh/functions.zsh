export_if_unset() {
    key="$1"
    value="$2"

    if [[ -z "${(P)key}" ]]; then
        export $key="$value"
    fi
}

export_if_diff() {
    key="$1"
    value="$2"

    [[ -z "${key}" ]] && return 1
    [[ -z "${value}" ]] && return 1

    if [[ "$value" != "${key}" ]]; then
        export $key="$value"
    fi
}

man_colored () {
    LESS_TERMCAP_md=$'\e[01;31m' \
    LESS_TERMCAP_me=$'\e[0m' \
    LESS_TERMCAP_us=$'\e[01;32m' \
    LESS_TERMCAP_ue=$'\e[0m' \
    LESS_TERMCAP_so=$'\e[45;93m' \
    LESS_TERMCAP_se=$'\e[0m' \
    command man "$@"
}

ghostty_cmd() {
    local cmd="$1"
    shift

    TERM=xterm-256color command "$cmd" "$@"
}

ghostty_ssh() {
    ghostty_cmd ssh "$@"
}

ssh-awake() {
    ssh -t "$@" "systemd-inhibit --what=sleep --who='ssh-awake' --why='Remote session active' --mode=block zsh -l"
}

check_macos_theme() {
    if defaults read -g AppleInterfaceStyle 2>/dev/null | grep -q Dark; then
        export_if_diff OS_THEME "Dark"
    else
        export_if_diff OS_THEME  "Light"
    fi
}

check_linux_theme() {
    if [[ -z "$XDG_CURRENT_DESKTOP" ]] || [[ "$XDG_CURRENT_DESKTOP" != "GNOME" ]]; then
        return
    fi

    if [[ `gsettings get org.gnome.desktop.interface color-scheme` =~ 'dark' ]]; then
        export_if_diff OS_THEME "Dark"
    else
        export_if_diff OS_THEME  "Light"
    fi
}

set_theme() {
    local theme="$1"

    [[ -z "${theme}" ]] && theme="Dark"

    export OS_THEME="$theme"
}

fresh() {
  chezmoi update

  case "$OS" in
    Darwin)
      brew update && brew upgrade
      ;;
    Linux)
      local distro="$(grep "^ID=" /etc/os-release | cut -d= -f2 | tr -d '"')"
      case "$distro" in
        debian)
          sudo apt update && sudo apt upgrade -y
          ;;
        arch)
          yay -Suy
          ;;
        *)
          echo "Unsupported Linux distribution: $distro"
          ;;
      esac
      ;;
    *)
      echo "Unsupported OS: $OS"
      ;;
  esac
}
