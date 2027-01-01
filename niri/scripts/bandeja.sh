#!/bin/sh
# Muestra u oculta un widget del lado derecho de la barra: bandeja.sh [id] (por defecto, la bandeja).
f=$HOME/.config/dms/settings.json
t=$(mktemp)
jq --arg w "${1:-systemTray}" '.barConfigs[0].rightWidgets |= map(if . == $w or (type == "object" and .id == $w) then {id: $w, enabled: ((type == "object" and .enabled == false))} else . end)' "$f" > "$t" && cat "$t" > "$f"
rm -f "$t"
