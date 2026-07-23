local COMP_DIR="${XDG_CACHE_HOME:-$HOME/.cache}/zsh/completions"
[[ -z "$(ls -A "$COMP_DIR" 2>/dev/null)" ]] && generate_zsh_completions

typeset -U fpath
fpath=("$COMP_DIR" $fpath)

if [[ -d "${HOMEBREW_PREFIX:-}/share/zsh/site-functions" ]]; then
	fpath+=("$HOMEBREW_PREFIX/share/zsh/site-functions")
fi

zmodload zsh/complist

# vi mode in the completion menu
bindkey -M menuselect 'h' vi-backward-char
bindkey -M menuselect 'k' vi-up-line-or-history
bindkey -M menuselect 'l' vi-forward-char
bindkey -M menuselect 'j' vi-down-line-or-history

autoload -Uz compinit && compinit
autoload -Uz bashcompinit && bashcompinit

# terraform
if command -v terraform >/dev/null 2>&1; then
	complete -o nospace -C $(which terraform) terraform
fi

zstyle ':completion:*' menu select
zstyle ':completion:*' verbose yes

# The pipeline of completer functions to try, in order:
#   _extensions  -> completers registered by plugins/tools
#   _complete    -> normal exact completion
#   _approximate -> fuzzy/typo-tolerant fallback if the above find nothing
zstyle ':completion:*' completer _extensions _complete _approximate

# Color/format
zstyle ':completion:*:*:*:*:descriptions' format '%F{green}-- %d --%f'
zstyle ':completion:*:*:*:*:corrections' format '%F{yellow}!- %d (errors: %e) -!%f'
zstyle ':completion:*:messages' format ' %F{purple} -- %d --%f'
zstyle ':completion:*:warnings' format ' %F{red}-- no matches found --%f'

# Colorize completions using $LS_COLORS
zstyle ':completion:*' list-colors ''

# Label each completion group by its tag instead of merging them into one
# unlabeled list
zstyle ':completion:*' group-name ''

# Specifically for `kill <TAB>`: color PID and process name columns
zstyle ':completion:*:*:kill:*:processes' list-colors '=(#b) #([0-9]#) ([0-9a-z-]#)*=01;34=0=01'

# How loosely to match what you type against candidates, tried in order:
#   m:{a-zA-Z}={A-Za-z}   -> case-insensitive (git ST<TAB> matches "status")
#   r:|[._-]=* r:|=*      -> partial-word match after separators
#                            (zsh_h<TAB> matches "zsh_history")
#   l:|=* r:|=*           -> substring anywhere in the word
zstyle ':completion:*' matcher-list 'm:{a-zA-Z}={A-Za-z}' 'r:|[._-]=* r:|=*' 'l:|=* r:|=*'

# Cache completion results to disk
zstyle ':completion:*' use-cache on
zstyle ':completion:*' cache-path "${XDG_CACHE_HOME:-$HOME/.cache}/zsh/.zcompcache"

# If there's already an exact match, skip extra fuzzy-globbing work
zstyle ':completion:*' accept-exact '*(N)'

# Automatically notice new executables added to $PATH without needing to manually run `rehash`
zstyle ':completion:*' rehash true

# Collapse repeated slashes (//) when completing paths
zstyle ':completion:*' squeeze-slashes true

# Text shown at the bottom when there are more matches than fit on screen
zstyle ':completion:*:default' list-prompt '%S%M matches%s'

# Text shown while scrolling through a long completion menu
zstyle ':completion:*' select-prompt '%SScrolling: %p%s'
