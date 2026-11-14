# Gotta go fast
alias c='clear'
alias h='history'
alias py='python3'
alias dbg='pwndbg'

# Better ls
alias ls='ls -h --color=auto'
alias l='ls -la'
alias ll='ls -l'
alias la='ls -lA'

# Zsh
alias zconf="cd $ZDOTDIR"
alias ztime="time ZSH_DEBUGRC=1 zsh -i -c exit"
alias zsource="source $HOME/.zshenv $ZDOTDIR/.zshrc"

# NeoVim
if command -v nvim &>/dev/null; then
	alias v='nvim'
	alias vsudo='sudo -sE nvim'
	alias vconf="runin nvim $NVIM_HOME"
	alias vzconf="runin nvim $ZDOTDIR"
	alias vdot="runin nvim $DOTFILES"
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
alias glog='git log --oneline --graph --decorate --all'
alias gpll='git pull'
alias gpsh='git push'
alias gpsf='git push --force-with-lease --force-if-includes'
alias gsth='git stash'
alias gf='git fetch'
alias gwhoami='echo "user.name:" (git config user.name) && echo "user.email:" (git config user.email)'
alias gr='git rebase'
alias gri='git rebase -i'
alias gl='lazygit'

# Dotfiles
alias dotconf="cd $DOTFILES"
alias gldot="runin lazygit $DOTFILES"

# Tmux
alias autotmux="touch $HOME/.auto_tmux"
alias noautotmux="rm -f $HOME/.auto_tmux"

# Kubernetes
alias k='kubectl'
alias k9a='k9s -A'
alias kctx='kubectx'
alias kns='kubens'

# C/C++
if [[ ! -z $CC ]]; then
	alias cc="$CC"
fi

if [[ ! -z $CXX ]]; then
	alias c++="$CXX"
fi
