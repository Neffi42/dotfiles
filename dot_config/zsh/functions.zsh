export_if_unset() {
    key="$1"
    value="$2"

    if [[ -z "${(P)key}" ]]; then
        export $key="$value"
    fi
}

man_colored () {
    LESS_TERMCAP_md=$'\e[01;31m' \
    LESS_TERMCAP_me=$'\e[0m' \
    LESS_TERMCAP_us=$'\e[01;32m' \
    LESS_TERMCAP_ue=$'\e[0m' \
    LESS_TERMCAP_so=$'\e[45;93m' \
    LESS_TERMCAP_se=$'\e[0m' \
    command man "$@"
}

ghostty_ssh() {
    TERM=xterm-256color command ssh "$@"
}
