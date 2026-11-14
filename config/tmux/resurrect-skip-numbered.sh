#!/bin/sh
# tmux-resurrect post-save-layout hook: drop sessions whose name is only digits (scratch sessions).
# $1 is the save file. Lines are tab separated, the session name is the 2nd field.
file=$1
awk -F '\t' '!($1 ~ /^(pane|window|state|grouped_session)$/ && $2 ~ /^[0-9]+$/)' "$file" >"$file.tmp" &&
	mv "$file.tmp" "$file"
