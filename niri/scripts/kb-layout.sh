#!/bin/sh
# Cambia de idioma y avisa con un toast de DMS (las notificaciones repetidas no volvían a salir).
niri msg action switch-layout next
sleep 0.1
name=$(niri msg -j keyboard-layouts | jq -r '.names[.current_idx]')
case $name in Spanish*) code=ES ;; *) code=EN ;; esac
dms ipc call toast hide >/dev/null
dms ipc call toast info "Teclado: $code" >/dev/null
