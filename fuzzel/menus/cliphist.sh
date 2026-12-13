#!/usr/bin/env sh

command -v cliphist >/dev/null 2>&1 || exit 1

choice=$(cliphist list | fuzzel --dmenu)

[ -n "$choice" ] || exit 0

printf '%s\n' "$choice" | cliphist decode | wl-copy
