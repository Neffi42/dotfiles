# All variables are universals here. They can be overridden with globals in config.fish

# Colorize man pages.
set -q LESS_TERMCAP_mb; or set -Ux LESS_TERMCAP_mb (set_color -o blue)
set -q LESS_TERMCAP_md; or set -Ux LESS_TERMCAP_md (set_color -o cyan)
set -q LESS_TERMCAP_me; or set -Ux LESS_TERMCAP_me (set_color normal)
set -q LESS_TERMCAP_so; or set -Ux LESS_TERMCAP_so (set_color -b white black)
set -q LESS_TERMCAP_se; or set -Ux LESS_TERMCAP_se (set_color normal)
set -q LESS_TERMCAP_us; or set -Ux LESS_TERMCAP_us (set_color -u magenta)
set -q LESS_TERMCAP_ue; or set -Ux LESS_TERMCAP_ue (set_color normal)

# Set editor variables.
set -q PAGER; or set -Ux PAGER 'less -FRX'
set -q VISUAL; or set -Ux VISUAL code
set -q EDITOR; or set -Ux EDITOR vim

# Set browser on macOS.
switch (uname -s)
case Darwin
    set -q BROWSER; or set -Ux BROWSER open
    set -q LDFLAGS; or set -Ux LD_FLAGS "-L/opt/homebrew/opt/llvm/lib/c++ -L/opt/homebrew/opt/llvm/lib/unwind -lunwind -L/opt/homebrew/opt/llvm/lib -L/opt/homebrew/opt/readline/lib"
    set -q CPPFLAGS; or set -Ux CPPFLAGS "-I/opt/homebrew/opt/llvm/include -I/opt/homebrew/opt/readline/include"
    set -q CFLAGS; or set -Ux CFLAGS "-I/opt/homebrew/opt/llvm/include -I/opt/homebrew/opt/readline/include"
case Linux
    if string match -q '*-orbstack*' (uname -r)
        set -gx DISPLAY host.docker.internal:0
    end
end

# XDG apps
set -q LESSHISTFILE; or set -Ux LESSHISTFILE $XDG_DATA_HOME/lesshst


# Other vars
set -q FISH_THEME; or set -U FISH_THEME nord
