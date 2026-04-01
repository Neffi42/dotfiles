# XDG
export XDG_CONFIG_HOME="$HOME/.config"
export XDG_DATA_HOME="$HOME/.local/share"
export XDG_STATE_HOME="$HOME/.local/state"
export XDG_CACHE_HOME="$HOME/.cache"

export ZSH_HOME="$ZDOTDIR"
export NVIM_HOME="$XDG_CONFIG_HOME/nvim"
export CHEZMOI_HOME="$XDG_DATA_HOME/chezmoi"

for dir in "$XDG_CONFIG_HOME" "$XDG_DATA_HOME" "$XDG_STATE_HOME" "$XDG_CACHE_HOME"; do
  [[ -d "$dir" ]] || mkdir -p "$dir"
done

# Set default color theme
[[ -z "${SSH_CONNECTION}" ]] && export OS_THEME="Dark"

# Editors
export PAGER='less -FRX'
export VISUAL=nvim
export EDITOR=nvim

# OS related env
export OS="$(uname -s)"
case "$OS" in
Darwin)
  [[ -z "${SSH_CONNECTION}" ]] && check_macos_theme

  export BROWSER=open

  if [[ -z "$HOMEBREW_PREFIX" ]]; then
    eval "$(/opt/homebrew/bin/brew shellenv)"
  fi
  export HOMEBREW_NO_ANALYTICS=1

  export PATH="$PATH:$(brew --prefix llvm)/bin"
  export CC="$(brew --prefix llvm)/bin/clang"
  export CXX="$(brew --prefix llvm)/bin/clang++"
  export LDFLAGS="-L$(brew --prefix llvm)/lib/c++ -L$(brew --prefix llvm)/lib/unwind -lunwind -L$(brew --prefix llvm)/lib -L$(brew --prefix readline)/lib"
  export CPPFLAGS="-I$(brew --prefix llvm)/include -I$(brew --prefix readline)/include"
  export CFLAGS="-I$(brew --prefix llvm)/include -I$(brew --prefix readline)/include"
  ;;

Linux)
  [[ -z "${SSH_CONNECTION}" ]] && check_linux_theme

  if [[ "$(uname -r)" == *-orbstack* ]]; then
    export DISPLAY="host.docker.internal:0"
  fi

  export MANGOHUD=1
  ;;
esac

# Antidote
antidote_dir="$ZDOTDIR"/.antidote
[[ -d ${antidote_dir} ]] || git clone --depth=1 https://github.com/mattmc3/antidote.git ${antidote_dir}
source ${antidote_dir}/antidote.zsh
antidote load

# Mason
if [[ -d "$XDG_DATA_HOME/nvim/mason/bin" ]]; then
  export PATH="$PATH:$XDG_DATA_HOME/nvim/mason/bin"
fi

# Orbstack
if [[ -f $HOME/.orbstack/shell/init.zsh ]]; then
  . ~/.orbstack/shell/init.zsh 2>/dev/null || :
fi

# Mise
if [[ -f $HOME/.local/bin/mise ]]; then
  eval "$($HOME/.local/bin/mise activate zsh)"
fi

# Go
if command -v go >/dev/null 2>&1; then
  export GOPATH="$HOME/.local/share/go"
  export GOBIN="$GOPATH/bin"
  export PATH="$PATH:$GOBIN"
fi
