#!/usr/bin/env sh

emoji_data=/usr/share/unicode-data/emoji/emoji-data.txt
unicode_data=/usr/share/unicode-data/UnicodeData.txt

[ -r "$emoji_data" ] && [ -r "$unicode_data" ] || exit 1

choice=$(
    awk '
    FNR == NR {
        split($0, fields, ";")
        if (fields[1] ~ /^[0-9A-F]+$/) names[fields[1]] = fields[2]
        next
    }
    /; (Emoji_Presentation|Emoji)[[:space:]]*#/ {
        split($0, fields, ";")
        points = fields[1]
        gsub(/[[:space:]]/, "", points)

        if (points ~ /\.\./) {
            split(points, range, /\.\./)
            first = strtonum("0x" range[1])
            last = strtonum("0x" range[2])
        } else {
            first = last = strtonum("0x" points)
        }

        for (cp = first; cp <= last; cp++) {
            key = sprintf("%04X", cp)
            if (!(key in names) || key in seen) continue
            seen[key] = 1

            name = tolower(names[key])
            gsub(/_/, " ", name)
            printf "%c %s\n", cp, name
        }
    }
    ' "$unicode_data" "$emoji_data" | fuzzel --dmenu
)

[ -n "$choice" ] || exit 0

printf '%s' "${choice%% *}" | wl-copy
