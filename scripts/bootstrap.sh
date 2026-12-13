#!/usr/bin/env sh

wl-paste --watch cliphist store >/dev/null 2>&1 &

"$HOME/.dots/scripts/reload.sh"
