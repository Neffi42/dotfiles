# Enable menu selection and smart case
zstyle ':completion:*' menu select
zstyle ':completion:*' matcher-list 'm:{[:lower:]}={[:upper:]}'

# Add completions directory to fpath
fpath+="$ZDOTDIR/completions"

if type brew &>/dev/null; then
  fpath+=$(brew --prefix)/share/zsh/site-functions
fi

# Load completion system
autoload -Uz compinit

# Rebuild dump file if needed
if [[ ! -s $ZDOTDIR/.zcompdump || $ZDOTDIR/.zcompdump -ot $ZDOTDIR/.zshrc ]]; then
  compinit
else
  compinit -C
fi
