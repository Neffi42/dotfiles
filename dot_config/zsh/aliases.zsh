# Gotta go fast
alias c='clear'
alias h='history'
alias k='kubectl'
alias py='python3'
alias ..='cd ..'
alias dbg='pwndbg'

# Better ls
alias ls='ls --color=auto'
alias ll='ls -lh'
alias la='ls -lah'
alias ldot='ls -ld .*'
alias lsa='ls -aGF'

# Zsh
alias zconf="cd $ZDOTDIR"

# NeoVim
if command -v nvim >/dev/null 2>&1; then
    alias v='nvim'
    alias sv='sudo -sE nvim'
    alias vconf="cd $XDG_CONFIG_HOME/nvim"
else
    alias v='vim'
    alias sv='sudo -sE vim'
fi

# Git
alias gs='git status -sb'
alias ga='git add'
alias gcl='git clone'
alias gcm='git commit -m'
alias gsw='git switch'
alias gswc='git switch -c'
alias glg='git log'
alias glog="git\ log\ --graph\ --pretty=\'\%Cred\%h\%Creset\ -\%C\(auto\)\%d\%Creset\ \%s\ \%Cgreen\(\%ad\)\ \%C\(bold\ blue\)\<\%an\>\%Creset\'\ --date=short"
alias gpll='git pull'
alias gpsh='git push'
alias gpf='git push --force-with-lease --force-if-includes'
alias gsh='git stash'
alias gf='git fetch'
alias gwhoami='echo "user.name:" (git config user.name) && echo "user.email:" (git config user.email)'
alias lg='lazygit'

# C/C++
if [[ ! -z $CC ]]; then
    alias cc="$CC"
fi

if [[ ! -z $CXX ]]; then
    alias c++="$CXX"
fi

# Ssh
if [[ $TERM == xterm-ghostty ]]; then
    alias ssh=ghostty_ssh
fi

# Podman
if command -v podman >/dev/null 2>&1; then
    alias docker="podman"
fi
