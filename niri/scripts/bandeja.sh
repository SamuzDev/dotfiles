#!/bin/sh
# Muestra u oculta los iconos de bandeja en la barra de DMS.
f=$HOME/.config/dms/settings.json
t=$(mktemp)
jq '.barConfigs[0].rightWidgets |= map(if . == "systemTray" or (type == "object" and .id == "systemTray") then {id: "systemTray", enabled: ((type == "object" and .enabled == false))} else . end)' "$f" > "$t" && cat "$t" > "$f"
rm -f "$t"
