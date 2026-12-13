#!/usr/bin/env sh

geometry=$(slurp) || exit
start=$(date +%s)

GRIM_DEFAULT_DIR="$HOME" grim -g "$geometry" || exit

file=$(find "$HOME" -maxdepth 1 -type f -newermt "@$((start - 1))" -printf '%T@ %p\n' | sort -nr | head -n 1 | cut -d' ' -f2-)

[ -n "$file" ] && notify-send -a dots -i "$file" "screenshot" "$file"
