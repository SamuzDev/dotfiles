# samuz dotfiles

My personal Linux rice setup with **niri** + **Mandara** + **fish** + **starship**.

<p align="center">
  <img src="https://raw.githubusercontent.com/SamuzDev/dotfiles/main/preview.png" width="600" alt="Desktop preview">
</p>

## Stack

| Component | Tool |
|-----------|------|
| Compositor | [niri](https://github.com/YaLTeR/niri) |
| Shell | [fish](https://fishshell.com/) |
| Prompt | [starship](https://starship.rs/) |
| Desktop Shell | [Mandara](https://github.com/theHamdiz/mandara) |
| Terminal | [wezterm](https://wezfurlong.github.io/wezterm/) |
| System Monitor | [btop](https://github.com/aristocratos/btop) |
| App Launcher | [fuzzel](https://codeberg.org/dnkl/fuzzel) |
| Git TUI | [lazygit](https://github.com/jesseduffield/lazygit) |
| System Info | [fastfetch](https://github.com/fastfetch-cli/fastfetch) |
| Audio Visualizer | [cava](https://github.com/karstensensensen/cava) |

## Included Configs

```
dotfiles/
├── niri/              # Niri compositor config
│   ├── config.kdl
│   └── cfg/
│       ├── animation.kdl
│       ├── autostart.kdl
│       ├── display.kdl
│       ├── input.kdl
│       ├── keybinds.kdl
│       ├── layout.kdl
│       ├── misc.kdl
│       └── rules.kdl
├── fish/              # Fish shell config
│   ├── config.fish
│   └── functions/
├── starship/          # Starship prompt
│   └── starship.toml
├── fastfetch/         # System info
│   ├── config.jsonc
│   ├── logo.txt
│   └── generate-config.sh
├── wezterm/          # Terminal config
│   └── wezterm.lua
├── btop/              # System monitor
│   └── btop.conf
├── cava/              # Audio visualizer
│   └── config
├── fuzzel/            # App launcher
│   └── fuzzel.ini
├── lazygit/           # Git TUI
│   └── config.yml
├── mandara/           # Mandara Shell config
│   └── config.toml
├── wallpapers/        # Wallpaper collection
│   ├── wallhaven-*.jpg
│   ├── tux.png
│   └── ...
├── spicetify/         # Spotify theme (text by darkthemer)
│   ├── config-xpui.ini
│   └── Themes/text/
└── install.sh         # Installer script
```

## Wallpapers

Wallpapers are included in the repo and copied to `~/.config/wallpapers` during installation.

## Installation

```bash
git clone https://github.com/samuz/dotfiles.git ~/.dotfiles
cd ~/.dotfiles
./install.sh
```

The installer will:
- Backup existing configs
- Create symlinks to dotfiles
- Check for installed dependencies
- Set fish as default shell

## Keybindings

| Key | Action |
|-----|--------|
| `Mod+Return` | Terminal |
| `Mod+B` | Browser |
| `Mod+Space` | App Launcher |
| `Mod+Shift+E` | Session Menu |
| `Ctrl+Shift+W` | Wallpaper Picker |
| `Alt+V` | Clipboard |
| `Mod+E` | File Manager |

## Dependencies

Install on CachyOS/Arch:

```bash
sudo pacman -S niri fish starship fastfetch wezterm btop fuzzel lazygit eza zoxide direnv cava
# Mandara Shell: see https://github.com/theHamdiz/mandara, then
mandara setup --compositor niri --autostart
```

## License

MIT
