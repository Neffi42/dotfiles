# Fzf
if command -v fzf >/dev/null 2>&1; then
    source <(fzf --zsh)
fi

# Auto-launch tmux only if via SSH and not already in a session
if [[ -n "$PS1" ]] && [[ -z "$TMUX" ]] && [[ -n "$SSH_CONNECTION" ]]; then
    tmux new-session -A -s main
fi
