#!/bin/sh
# Cambia de idioma y avisa; -r reemplaza el aviso anterior, -e no lo guarda en el historial.
niri msg action switch-layout next
sleep 0.1
name=$(niri msg -j keyboard-layouts | jq -r '.names[.current_idx]')
case $name in Spanish*) code=ES ;; *) code=EN ;; esac
notify-send -e -r 9911 -t 1200 -a Teclado -i "$HOME/.config/niri/scripts/kb.svg" "Teclado: $code" "$name"
