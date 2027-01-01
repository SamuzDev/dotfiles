# function fish_greeting
#     echo -ne '\x1b[38;5;16m'  # Set colour to primary
#     echo '     ______           __          __  _       '
#     echo '    / ____/___ ____  / /__  _____/ /_(_)___ _ '
#     echo '   / /   / __ `/ _ \/ / _ \/ ___/ __/ / __ `/ '
#     echo '  / /___/ /_/ /  __/ /  __(__  ) /_/ / /_/ /  '
#     echo '  \____/\__,_/\___/_/\___/____/\__/_/\__,_/   '
#     set_color normal
#     command -v fastfetch &> /dev/null && fastfetch --key-padding-left 5
# end

function fish_greeting
    if command -v fastfetch > /dev/null
        # una imagen al azar de ~/.config/fastfetch/art; sin imágenes, el logo de config.jsonc
        set -l art ~/.config/fastfetch/art/*.png ~/.config/fastfetch/art/*.gif
        if set -q art[1]
            fastfetch --logo (random choice $art)
        else
            fastfetch
        end
    end
end
