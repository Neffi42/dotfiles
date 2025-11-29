# XDG
export_if_unset XDG_CONFIG_HOME "$HOME/.config"
export_if_unset XDG_DATA_HOME "$HOME/.local/share"
export_if_unset XDG_STATE_HOME "$HOME/.local/state"
export_if_unset XDG_CACHE_HOME "$HOME/.cache"

export_if_unset ZSH_HOME "$ZDOTDIR"
export_if_unset NVIM_HOME "$XDG_CONFIG_HOME/nvim"

for dir in "$XDG_CONFIG_HOME" "$XDG_DATA_HOME" "$XDG_STATE_HOME" "$XDG_CACHE_HOME"; do
    [[ -d "$dir" ]] || mkdir -p "$dir"
done

# Homebrew
if [[ -d "/opt/homebrew" ]]; then
    if [[ -z "$HOMEBREW_PREFIX" ]]; then
        eval "$(/opt/homebrew/bin/brew shellenv)"
    fi
    export_if_unset HOMEBREW_NO_ANALYTICS 1
fi

# Antidote
antidote_dir="$ZDOTDIR"/.antidote
[[ -d ${antidote_dir} ]] || git clone --depth=1 https://github.com/mattmc3/antidote.git ${antidote_dir}
source ${antidote_dir}/antidote.zsh
antidote load

# Orbstack
if [[ -f $HOME/.orbstack/shell/init.zsh ]]; then
    . ~/.orbstack/shell/init.zsh 2>/dev/null || :
fi

# fnm
FNM_PATH="$HOME/.local/share/fnm"
if [ -d "$FNM_PATH" ]; then
    export PATH="$PATH:$HOME/.local/share/fnm"
    eval "$(fnm env)"
fi

# MangoHud
if command -v mangohud >/dev/null 2>&1; then
    export_if_unset MANGOHUD 1
fi

# Mise
if [[ -f $HOME/.local/bin/mise ]]; then
    eval "$($HOME/.local/bin/mise activate zsh)"
fi

# Opam
if [[ -f "$HOME/.opam/opam-init/init.zsh" ]]; then
    . "$HOME/.opam/opam-init/init.zsh"
fi

# Podman
if command -v podman >/dev/null 2>&1; then
    export_if_unset PODMAN_COMPOSE_WARNING_LOGS 0
fi

# Go
if command -v go >/dev/null 2>&1; then
    export_if_unset GOPATH "$HOME/.local/share/go"
    export_if_unset GOBIN "$GOPATH/bin"
    export PATH="$PATH:$GOBIN"
fi

# Editors
export_if_unset PAGER 'less -FRX'
export_if_unset VISUAL nvim
export_if_unset EDITOR nvim

# Set default color theme
[[ -z "${SSH_CONNECTION}" ]] && export_if_unset OS_THEME "Dark"

# OS related env
case "$(uname -s)" in
Darwin)
    [[ -z "${SSH_CONNECTION}" ]] && check_macos_theme

    export_if_unset BROWSER open

    export PATH="$PATH:$(brew --prefix llvm)/bin"
    export CC="$(brew --prefix llvm)/bin/clang"
    export CXX="$(brew --prefix llvm)/bin/clang++"
    export_if_unset LDFLAGS "-L$(brew --prefix llvm)/lib/c++ -L$(brew --prefix llvm)/lib/unwind -lunwind -L$(brew --prefix llvm)/lib -L$(brew --prefix readline)/lib"
    export_if_unset CPPFLAGS "-I$(brew --prefix llvm)/include -I$(brew --prefix readline)/include"
    export_if_unset CFLAGS "-I$(brew --prefix llvm)/include -I$(brew --prefix readline)/include"

    export_if_unset JAVA_HOME "/Applications/Android Studio.app/Contents/jbr/Contents/Home"
    export_if_unset ANDROID_HOME "$HOME/Library/Android/sdk"

    if [[ -d "$ANDROID_HOME/ndk" ]]; then
        latest_ndk=$(ls -1 "$ANDROID_HOME/ndk" | sort -V | tail -n1)
        : ${NDK_HOME:="$ANDROID_HOME/ndk/$latest_ndk"}
        export NDK_HOME
    fi
    ;;

Linux)
    [[ -z "${SSH_CONNECTION}" ]] && check_linux_theme

    if [[ "$(uname -r)" == *-orbstack* ]]; then
        export DISPLAY="host.docker.internal:0"
    fi
    ;;
esac
