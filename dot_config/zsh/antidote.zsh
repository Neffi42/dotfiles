antidote_dir="${ANTIDOTE_DATA_DIR:-${XDG_DATA_HOME:-$HOME/.local/share}/antidote}"

[[ -d "${antidote_dir}" ]] || git clone --depth=1 https://github.com/mattmc3/antidote.git "${antidote_dir}"
source "${antidote_dir}/antidote.zsh"

antidote load
