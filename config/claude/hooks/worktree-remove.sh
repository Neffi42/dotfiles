#!/usr/bin/env bash
# WorktreeRemove hook, pair of worktree-create.sh. Claude Code does not fall back to git when
# this hook exists, so it removes the worktree and its branch itself.
set -euo pipefail

wt=$(jq -r .worktree_path)
[ -d "$wt" ] || exit 0

common=$(git -C "$wt" rev-parse --path-format=absolute --git-common-dir)
branch=$(git -C "$wt" symbolic-ref --quiet --short HEAD || true)

git --git-dir="$common" worktree remove --force "$wt" >&2
# -d, not -D: a branch with unmerged commits is kept
if [ -n "$branch" ]; then
	git --git-dir="$common" branch -d "$branch" >&2 || true
fi
rmdir "$(dirname "$wt")" 2>/dev/null || true
