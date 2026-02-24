function man_colored() {
  LESS_TERMCAP_md=$'\e[01;31m' \
    LESS_TERMCAP_me=$'\e[0m' \
    LESS_TERMCAP_us=$'\e[01;32m' \
    LESS_TERMCAP_ue=$'\e[0m' \
    LESS_TERMCAP_so=$'\e[45;93m' \
    LESS_TERMCAP_se=$'\e[0m' \
    command man "$@"
}

function ghostty_cmd() {
  local cmd="$1"
  shift

  TERM=xterm-256color command "$cmd" "$@"
}

function ghostty_ssh() {
  ghostty_cmd ssh "$@"
}

function ssh-awake() {
  ssh -t "$@" "systemd-inhibit --what=sleep --who='ssh-awake' --why='Remote session active' --mode=block zsh -l"
}

function check_macos_theme() {
  if defaults read -g AppleInterfaceStyle 2>/dev/null | grep -q Dark; then
    export OS_THEME="Dark"
  else
    export OS_THEME="Light"
  fi
}

function check_linux_theme() {
  if [[ -z "$XDG_CURRENT_DESKTOP" ]] || [[ "$XDG_CURRENT_DESKTOP" != "GNOME" ]]; then
    return
  fi

  if [[ $(gsettings get org.gnome.desktop.interface color-scheme) =~ 'dark' ]]; then
    export OS_THEME="Dark"
  else
    export OS_THEME="Light"
  fi
}

function set_theme() {
  local theme="$1"

  [[ -z "${theme}" ]] && theme="Dark"

  export OS_THEME="$theme"
}

function fresh() {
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
