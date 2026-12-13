#!/usr/bin/env sh

link() {
	local src="$1"
	local dst="$2"

	mkdir -p "$src" "$(dirname "$dst")"

	rm -rf "$dst"
	ln -s "$src" "$dst"

	echo "$dst -> $(readlink "$dst")"
}

link ~/.dots/fontconfig ~/.config/fontconfig
link ~/.dots/matugen ~/.config/matugen
link ~/.dots/hypr ~/.config/hypr
link ~/.dots/waybar ~/.config/waybar
link ~/.dots/foot ~/.config/foot
link ~/.dots/nvim ~/.nvim/lua/custom
link ~/.dots/fuzzel ~/.config/fuzzel
link ~/.dots/dunst ~/.config/dunst
link ~/.dots/gtk/gtk-3.0 ~/.config/gtk-3.0
link ~/.dots/gtk/gtk-4.0 ~/.config/gtk-4.0
link ~/.dots/gtk/themes/dots ~/.local/share/themes/dots
