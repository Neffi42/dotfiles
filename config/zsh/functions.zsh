function runin() {
	local cmd=$1 dir=$2 ret
	[[ -n $cmd && -n $dir ]] || {
		print -u2 "usage: runin <command> <directory> [args...]"
		return 2
	}
	shift 2

	pushd -q "$dir" || return 1
	"$cmd" "$@"
	ret=$?
	popd -q
	return $ret
}

function zvm_after_init() {
	# fzf
	if command -v fzf &>/dev/null; then
		source <(fzf --zsh)
	fi

	# vi mode in the completion menu
	bindkey -M menuselect 'h' vi-backward-char
	bindkey -M menuselect 'k' vi-up-line-or-history
	bindkey -M menuselect 'l' vi-forward-char
	bindkey -M menuselect 'j' vi-down-line-or-history
}

function clip() {
	local input
	if (($# > 0)); then
		input="$*"
	else
		input="$(cat)"
	fi

	if [[ "$OSTYPE" == darwin* ]]; then
		printf '%s' "$input" | pbcopy
	elif [[ -n "$WAYLAND_DISPLAY" ]] && command -v wl-copy &>/dev/null; then
		printf '%s' "$input" | wl-copy
	elif command -v xclip &>/dev/null; then
		printf '%s' "$input" | xclip -selection clipboard
	elif command -v xsel &>/dev/null; then
		printf '%s' "$input" | xsel --clipboard --input
	else
		print -u2 "clip: no clipboard utility found (install xclip, xsel, or wl-clipboard)"
		return 1
	fi
}

function ssht() {
	local session=main
	if [[ $1 == -s ]]; then
		[[ -n $2 ]] || {
			print -u2 "ssht: -s needs a session name"
			return 2
		}
		session=$2
		shift 2
	fi
	ssh -t "$@" tmux -u new-session -A -s "$session"
}

# Git worktrees, one tmux session each. Worktrees live next to the main repo in <repo>.wt/<branch>.
# Sets main, dir and name in the caller's scope.
function _wt_resolve() {
	local common
	common=$(git rev-parse --path-format=absolute --git-common-dir 2>/dev/null) || {
		print -u2 "not in a git repository"
		return 1
	}
	main=${common:h}
	dir="${main:h}/${main:t}.wt/$1"
	name="${main:t}/$1"
	name=${name//[.:]/_}
}

# Save tmux state with tmux-resurrect, run by the server so it survives the caller's session being killed
function _tmux_save() {
	local save
	save=$(tmux show-option -gqv @resurrect-save-script-path 2>/dev/null)
	[[ -n $save ]] && tmux run-shell -b "sleep 1; '$save' quiet"
}

function wt() {
	local branch=$1 base=${2:-HEAD} main dir name
	[[ -n $branch ]] || {
		print -u2 "usage: wt <branch> [base]"
		return 2
	}
	_wt_resolve "$branch" || return 1

	if [[ ! -d $dir ]]; then
		# Existing local branch, or a single remote's branch (git DWIMs the tracking branch)
		if git show-ref --quiet --verify "refs/heads/$branch" ||
			[[ -n $(git for-each-ref --format=x "refs/remotes/*/$branch") ]]; then
			git worktree add "$dir" "$branch" || return 1
		else
			git worktree add -b "$branch" "$dir" "$base" || return 1
		fi
	fi

	if command -v tmux &>/dev/null; then
		if ! tmux has-session -t "=$name" 2>/dev/null; then
			tmux new-session -ds "$name" -c "$dir" && _tmux_save
		fi
		if [[ -n $TMUX ]]; then
			tmux switch-client -t "=$name"
		else
			tmux attach-session -t "=$name"
		fi
	else
		cd "$dir"
	fi
}

function wtrm() {
	local force=() branch main dir name
	[[ $1 == -f ]] && {
		force=(--force)
		shift
	}
	branch=${1:-$(git branch --show-current 2>/dev/null)}
	[[ -n $branch ]] || {
		print -u2 "usage: wtrm [-f] [branch]"
		return 2
	}
	_wt_resolve "$branch" || return 1
	[[ -d $dir ]] || {
		print -u2 "wtrm: no worktree at $dir"
		return 1
	}

	[[ $PWD == $dir || $PWD == $dir/* ]] && cd "$main"
	git worktree remove $force "$dir" || return 1
	# Last: this may kill the session we're running in
	_tmux_save
	tmux kill-session -t "=$name" 2>/dev/null
	return 0
}

function _wt() {
	local -a branches
	branches=(${(fu)"$(
		git for-each-ref --format='%(refname:lstrip=2)' refs/heads 2>/dev/null
		git for-each-ref --format='%(refname:lstrip=3)' refs/remotes 2>/dev/null | grep -vx HEAD
	)"})
	compadd -a branches
}

function _wtrm() {
	local -a branches
	# Skip the first block (main worktree)
	branches=(${(f)"$(git worktree list --porcelain 2>/dev/null |
		awk '/^$/ { b++ } b && sub(/^branch refs\/heads\//, "")')"})
	compadd -a branches
}
