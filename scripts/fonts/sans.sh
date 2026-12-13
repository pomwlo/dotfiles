#!/usr/bin/env sh

dir=~/.dots/fontconfig/conf.d
mkdir -p "$dir"

cat > "$dir/99-sans.conf" <<EOF
<?xml version="1.0"?>
<!DOCTYPE fontconfig SYSTEM "urn:fontconfig:fonts.dtd">
<fontconfig>
  <alias binding="same">
    <family>sans-serif</family>
    <prefer>
      <family>$*</family>
    </prefer>
  </alias>
  <alias binding="same">
    <family>ui-sans-serif</family>
    <prefer>
      <family>$*</family>
    </prefer>
  </alias>
  <alias binding="same">
    <family>ui sans-serif</family>
    <prefer>
      <family>$*</family>
    </prefer>
  </alias>
  <alias binding="same">
    <family>system-ui</family>
    <prefer>
      <family>$*</family>
    </prefer>
  </alias>
</fontconfig>
EOF

echo "Sans font updated: $*"
