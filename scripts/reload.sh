#!/usr/bin/env sh

start_ms=$(date +%s%3N)

start() {
    if pgrep -x "$1" >/dev/null 2>&1; then
        return 1
    fi

    "$1" >/dev/null 2>&1 &
    echo "Started $1"
}

reloaded=""

if ! start dunst; then
    if command -v dunstctl >/dev/null 2>&1; then
        dunstctl reload >/dev/null 2>&1
        reloaded="dunst"
    fi
fi

start awww-daemon || echo "awww-daemon already running"

if ! start waybar; then
    pkill -SIGUSR2 -x waybar 2>/dev/null || true
    reloaded="${reloaded:+$reloaded, }waybar"
fi

"$HOME/.dots/scripts/wallpapers/update.sh"

hyprctl reload >/dev/null 2>&1 || true

if [ -n "$reloaded" ]; then
    elapsed=$(( $(date +%s%3N) - start_ms ))
    notify-send -a dots -u low "reloaded desktop" "took ${elapsed} ms" >/dev/null 2>&1 || true
fi
