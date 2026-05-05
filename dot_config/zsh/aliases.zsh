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
alias ztime="time ZSH_DEBUGRC=1 zsh -i -c exit"
alias zsource="source $ZDOTDIR/.zshrc"

# NeoVim
if command -v nvim >/dev/null 2>&1; then
	alias v='nvim'
	alias sv='sudo -sE nvim'
	alias vconf="nvim $NVIM_HOME"
	alias vzconf="nvim $ZDOTDIR"
	alias vgodot="nvim --listen /tmp/godot.pipe"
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
alias lg='lazygit'

# Chezmoi
alias moiconf="cd $CHEZMOI_HOME"
alias lgmoi="lazygit -p $CHEZMOI_HOME"

# Mise
alias mug="mise use --global"
alias mu="mise use"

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

# Macos
if [[ $OS == Darwin ]]; then
	alias steam="wine $HOME/.wine/drive_c/Program\ Files\ \(x86\)/Steam/steam.exe"
fi
