#!/usr/bin/env bash
# Claude Code reads the worktree path from the last line of stdout: everything else goes to stderr.
set -euo pipefail

input=$(cat)
cwd=$(jq -r .cwd <<<"$input")
name=$(jq -r .name <<<"$input")

common=$(git -C "$cwd" rev-parse --path-format=absolute --git-common-dir)
repo=$(basename "$(dirname "$common")")
dir="${XDG_CACHE_HOME:-$HOME/.cache}/claude/worktrees/$repo/$name"
branch="worktree-$name"

if [ -d "$dir" ]; then
	echo "$dir"
	exit 0
fi

mkdir -p "$(dirname "$dir")"
if git -C "$cwd" show-ref --verify --quiet "refs/heads/$branch"; then
	git -C "$cwd" worktree add "$dir" "$branch" >&2
else
	# Same base as worktree.baseRef "fresh": the remote default branch, local HEAD without one
	base=HEAD
	if default=$(git -C "$cwd" symbolic-ref --quiet --short refs/remotes/origin/HEAD); then
		git -C "$cwd" fetch --quiet origin "${default#origin/}" >&2 || true
		base=$default
	fi
	git -C "$cwd" worktree add --no-track -b "$branch" "$dir" "$base" >&2
fi

echo "$dir"
