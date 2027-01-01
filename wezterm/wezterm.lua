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

-- Tema: cálido
config.colors = {
    foreground = "#e8ddd0",
    background = "#17130f",
    cursor_bg = "#e8ddd0",
    cursor_fg = "#17130f",
    cursor_border = "#e8ddd0",
    selection_bg = "#3a312a",
    selection_fg = "#d8a86a",
    ansi = {
        "#3a312a", -- black
        "#ffb4ab", -- red
        "#c9b27c", -- green
        "#d8a86a", -- yellow
        "#e8ddd0", -- blue
        "#a8795c", -- magenta
        "#b9a48c", -- cyan
        "#e8ddd0", -- white
    },
    brights = {
        "#7c6c5c", -- black
        "#ffb4ab", -- red
        "#c9b27c", -- green
        "#d8a86a", -- yellow
        "#e8ddd0", -- blue
        "#a8795c", -- magenta
        "#b9a48c", -- cyan
        "#e8ddd0", -- white
    },
}

-- Shift+Enter -> ESC + CR (igual que en Alacritty)
config.keys = {
    { key = "Enter", mods = "SHIFT", action = wezterm.action.SendString("\x1b\r") },
}

return config
