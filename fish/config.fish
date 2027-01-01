if status is-interactive
    # Starship custom prompt
    command -v starship &> /dev/null && starship init fish | source

    # Direnv + Zoxide
    command -v direnv &> /dev/null && direnv hook fish | source
    command -v zoxide &> /dev/null && zoxide init fish --cmd cd | source

    # Colores ANSI: salen del tema de la terminal, que sigue al wallpaper
    set -gx LS_COLORS "di=1;34:ln=36:so=35:pi=33:ex=32:bd=33:cd=33:su=31:sg=31:tw=34:ow=34:st=37:or=31"

    # Better ls
    command -v lsd &> /dev/null && alias ls='lsd --icon=auto --group-directories-first'

    # Abbrs
    abbr lg 'lazygit'
    abbr gd 'git diff'
    abbr ga 'git add .'
    abbr gc 'git commit -am'
    abbr gl 'git log'
    abbr gs 'git status'
    abbr gst 'git stash'
    abbr gsp 'git stash pop'
    abbr gp 'git push'
    abbr gpl 'git pull'
    abbr gsw 'git switch'
    abbr gsm 'git switch main'
    abbr gb 'git branch'
    abbr gbd 'git branch -d'
    abbr gco 'git checkout'
    abbr gsh 'git show'

    abbr l 'ls'
    abbr ll 'tree -L 1 --dirsfirst'
    abbr la 'ls -a'
    abbr lla 'ls -la'
    abbr lt 'tree -L 2 --dirsfirst'

    abbr cls 'clear'
    abbr zed 'zeditor .'

    # For jumping between prompts in foot terminal
    function mark_prompt_start --on-event fish_prompt
        echo -en "\e]133;A\e\\"
    end

    # Custom fish config
    set -q XDG_CONFIG_HOME && set -l cConf $XDG_CONFIG_HOME/caelestia || set -l cConf $HOME/.config/caelestia
    source $cConf/user-config.fish 2> /dev/null
end

# SSH agent for git commit signing
if not set -q SSH_AUTH_SOCK
    eval (ssh-agent -s -a /tmp/ssh-agent.sock)
    set -gx SSH_AUTH_SOCK /tmp/ssh-agent.sock
end
ssh-add ~/.ssh/id_ed25519 2>/dev/null

export MOZ_ENABLE_WAYLAND=1
export GDK_BACKEND=wayland

fnm env --use-on-cd | source

# bun
set --export BUN_INSTALL "$HOME/.bun"
set --export PATH $BUN_INSTALL/bin $PATH

# bun
set --export BUN_INSTALL "$HOME/.bun"
set --export PATH $BUN_INSTALL/bin $PATH
