#!/bin/sh
# remind "<date time>" "<text>" | remind list | remind rm <id>
set -eu
data=${XDG_DATA_HOME:-$HOME/.local/share}/remind
units=${XDG_CONFIG_HOME:-$HOME/.config}/systemd/user

remove() {
    systemctl --user disable --now --quiet "remind-$1.timer" 2>/dev/null || true
    rm -f "$units/remind-$1.timer" "$units/remind-$1.service" "$data/$1"
    systemctl --user daemon-reload
}

usage() {
    echo 'usage: remind "2027-01-05 09:00" "Pay the internet bill"  (also "tomorrow 9:00")'
    echo '       remind list | remind rm <id>'
    exit 1
}

case ${1:-} in
list)
    for f in "$data"/*; do
        [ -e "$f" ] || { echo "No reminders."; exit 0; }
        id=${f##*/}
        printf '%s  %s  %s\n' "$id" "$(sed -n 's/^OnCalendar=//p' "$units/remind-$id.timer")" "$(cat "$f")"
    done ;;
rm)
    [ -e "$data/${2:-/}" ] || { echo "No such reminder: ${2:-}"; exit 1; }
    remove "$2"; echo "Removed $2" ;;
fire)  # called by the timer; keeps the reminder if the notice could not be shown
    [ -e "$data/$2" ] || exit 0
    notify-send -u critical -a Reminder "Reminder" "$(cat "$data/$2")"
    remove "$2" ;;
*)
    [ $# -eq 2 ] && [ -n "$1" ] && [ -n "$2" ] || usage
    when=$(date -d "$1" '+%Y-%m-%d %H:%M:%S') || usage
    [ "$(date -d "$when" +%s)" -gt "$(date +%s)" ] || { echo "That time has already passed: $when"; exit 1; }
    mkdir -p "$data" "$units"
    id=$(date +%s%N | tail -c 7)
    printf '%s\n' "$2" > "$data/$id"
    cat > "$units/remind-$id.service" <<U
[Unit]
Description=Reminder $id
After=graphical-session.target

[Service]
Type=oneshot
ExecStart=$HOME/.config/niri/scripts/remind.sh fire $id
Restart=on-failure
RestartSec=15
U
    cat > "$units/remind-$id.timer" <<U
[Unit]
Description=Reminder $id

[Timer]
OnCalendar=$when
AccuracySec=1s
Persistent=true

[Install]
WantedBy=timers.target
U
    systemctl --user daemon-reload
    systemctl --user enable --now --quiet "remind-$id.timer"
    echo "Reminder $id set for $when" ;;
esac
