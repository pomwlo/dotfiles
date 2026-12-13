#!/usr/bin/env sh

wallpapers="$HOME/.dots/wallpapers"

choice=$(
    for file in "$wallpapers"/*; do
        [ -f "$file" ] || continue
        printf '%s\n' "${file##*/}"
    done | sort | fuzzel --dmenu
)

[ -n "$choice" ] || exit 0

"$HOME/.dots/scripts/wallpapers/set.sh" "$wallpapers/$choice"
"$HOME/.dots/scripts/reload.sh"
