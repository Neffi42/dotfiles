fpath+="$ZDOTDIR/completions"

if type brew &>/dev/null; then
    fpath+=$(brew --prefix)/share/zsh/site-functions
fi

if type vagrant &>/dev/null; then
    fpath+=/opt/vagrant/embedded/gems/gems/vagrant-2.4.7/contrib/zsh
fi

autoload -Uz compinit
compinit
