#!/usr/bin/env sh

dir=~/.dots/fontconfig/conf.d
mkdir -p "$dir"

cat > "$dir/99-mono.conf" <<EOF
<?xml version="1.0"?>
<!DOCTYPE fontconfig SYSTEM "urn:fontconfig:fonts.dtd">
<fontconfig>
  <alias binding="same">
    <family>monospace</family>
    <prefer>
      <family>$*</family>
    </prefer>
  </alias>
  <alias binding="same">
    <family>ui-monospace</family>
    <prefer>
      <family>$*</family>
    </prefer>
  </alias>
  <alias binding="same">
    <family>ui monospace</family>
    <prefer>
      <family>$*</family>
    </prefer>
  </alias>
  <alias binding="same">
    <family>fixed</family>
    <prefer>
      <family>$*</family>
    </prefer>
  </alias>
</fontconfig>
EOF

echo "Monospace font updated: $*"
