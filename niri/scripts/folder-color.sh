#!/bin/sh
# Pinta las carpetas de Papirus con el color que usa ls en el tema de DMS.
set -eu
theme=$HOME/.config/wezterm/colors/dank-theme.toml
c=$(sed -n "s/^ansi *= *\[//p" "$theme" | tr -d "]' " | cut -d, -f5)
case $c in \#??????) ;; *) echo "no color in $theme"; exit 1 ;; esac
r=${c#\#}; g=${r#??}; b=${g#??}; r=${r%????}; g=${g%??}
back=$(printf '#%02x%02x%02x' $((0x$r * 80 / 100)) $((0x$g * 80 / 100)) $((0x$b * 80 / 100)))

# se parte siempre del azul original del sistema, así se puede repetir
cd "$HOME/.local/share/icons"
find Papirus Papirus-Dark -type f \( -name 'folder-blue*.svg' -o -name 'user-blue*.svg' \) | while read -r f; do
    [ -f "/usr/share/icons/$f" ] && sed "s/#5294e2/$c/gI; s/#4877b1/$back/gI" "/usr/share/icons/$f" > "$f"
done
gtk-update-icon-cache -qtf Papirus; gtk-update-icon-cache -qtf Papirus-Dark

# cambiar de tema y volver hace que las apps abiertas recarguen los iconos
now=$(gsettings get org.gnome.desktop.interface icon-theme | tr -d "'")
gsettings set org.gnome.desktop.interface icon-theme hicolor
sleep 1
gsettings set org.gnome.desktop.interface icon-theme "$now"
echo "folders: $c"
