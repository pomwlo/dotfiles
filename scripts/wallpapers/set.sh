#!/usr/bin/env sh

ln -sfn "$1" "$HOME/.dots/wallpaper"
echo "Wallpaper set: $1"

notify-send -a dots -u low -i "$1" "chanaged wallpaper" "${1##*/}" >/dev/null 2>&1 || true
