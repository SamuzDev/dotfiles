#!/bin/sh
# Show DMS desktop widgets only while the focused workspace has no windows.
last=
niri msg -j event-stream | while read -r ev; do
    case $ev in *Workspace*|*Window*) ;; *) continue ;; esac
    if niri msg -j workspaces | jq -e '.[]|select(.is_focused)|.active_window_id==null' >/dev/null; then
        want=enable
    else
        want=disable
    fi
    [ "$want" = "$last" ] && continue
    ok=1
    for w in $(dms ipc call desktopWidget list | cut -d' ' -f1); do
        dms ipc call desktopWidget "$want" "$w" >/dev/null || ok=0
    done
    [ $ok = 1 ] && last=$want
done
