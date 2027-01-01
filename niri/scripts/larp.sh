#!/bin/sh
# Abre el escritorio "de exhibición": reloj, fastfetch, cava y lavat flotando.
export LD_LIBRARY_PATH="$HOME/.local/lib/niri-compat"
# el último escritorio de niri siempre está vacío
niri msg action focus-workspace "$(niri msg -j workspaces | jq '[.[].idx] | max')"

win() { # nombre ancho alto x y comando...
    name=larp-$1 w=$2 h=$3 x=$4 y=$5; shift 5
    setsid -f wezterm start --always-new-process --class "$name" -- "$@" >/dev/null 2>&1
    for _ in $(seq 50); do
        id=$(niri msg -j windows | jq "first(.[] | select(.app_id==\"$name\" and .is_floating==false) | .id)")
        [ -n "$id" ] && break
        sleep 0.1
    done
    [ -n "$id" ] || return
    niri msg action move-window-to-floating --id "$id"
    niri msg action set-window-width --id "$id" "$w"
    niri msg action set-window-height --id "$id" "$h"
    niri msg action move-floating-window --id "$id" -x "$x" -y "$y"
}

# sleep: que el programa arranque cuando la ventana ya tiene su tamaño
win reloj 498 276 16   36  sh -c 'sleep 0.8; exec peaclock'
win fetch 973 470 910  35  sh -c 'sleep 0.8; exec fish'
win cava  710 307 22   832 sh -c 'sleep 0.8; exec cava'
win lavat 760 451 1017 603 sh -c 'sleep 0.8; exec lavat'
