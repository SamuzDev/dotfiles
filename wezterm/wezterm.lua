-- WezTerm (réplica de mi alacritty.toml)
local wezterm = require("wezterm")
local config = wezterm.config_builder()

-- Fuente
config.font = wezterm.font("JetBrainsMono Nerd Font")
config.font_size = 11.0

-- Ventana
config.window_background_opacity = 0.88
config.window_close_confirmation = "NeverPrompt"
config.hide_tab_bar_if_only_one_tab = true
config.use_fancy_tab_bar = false

-- Tema: colores que DMS saca del wallpaper
config.color_scheme = "dank-theme"
wezterm.add_to_config_reload_watch_list(wezterm.config_dir .. "/colors/dank-theme.toml")

-- Shift+Enter -> ESC + CR (igual que en Alacritty)
config.keys = {
    { key = "Enter", mods = "SHIFT", action = wezterm.action.SendString("\x1b\r") },
}

return config
