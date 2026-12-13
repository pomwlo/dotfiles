#!/usr/bin/env sh

wallpaper="$HOME/.dots/wallpaper"

if [ ! -e "$wallpaper" ]; then
    for file in "$HOME/.dots/wallpapers"/*; do
        [ -f "$file" ] || continue
        ln -s "$file" "$wallpaper"
        echo "Linked $wallpaper -> $file"
        break
    done
fi

[ -e "$wallpaper" ] || exit 1

awww img "$wallpaper" --transition-type center
echo "Wallpaper updated: $(readlink "$wallpaper")"

matugen image "$wallpaper"
echo "Updated matugen themes"
