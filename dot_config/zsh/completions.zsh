# Add completions directory to fpath
fpath+="$ZDOTDIR/completions"

if type brew &>/dev/null; then
  fpath+=$(brew --prefix)/share/zsh/site-functions
fi

# Load completion system
autoload -U compinit
compinit

# Enable menu selection and smart case
zstyle ':completion:*' menu select
zstyle ':completion:*' matcher-list 'm:{[:lower:]}={[:upper:]}'
