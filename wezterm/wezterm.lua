-- Pull in the wezterm API
local wezterm = require 'wezterm'
local act = wezterm.action

-- This will hold the configuration.
local config = wezterm.config_builder()

-- This is where you actually apply your config choices.

config.front_end = "WebGpu"

config.window_decorations = "RESIZE"

config.initial_cols = 120
config.initial_rows = 28

-- or, changing the font size and color scheme.
config.font = wezterm.font("Agave Nerd Font Mono", {weight="Regular", stretch="Normal", style="Normal"})
config.font_size = 11
config.color_scheme = 'AdventureTime'

config.keys = {
  { key = 'LeftArrow', mods = 'CTRL|SHIFT', action = act.ActivateTabRelative(-1) },
  { key = 'RightArrow', mods = 'CTRL|SHIFT', action = act.ActivateTabRelative(1) },
  { key = 'PageUp', mods = 'CTRL', action = act.DisableDefaultAssignment },
  { key = 'PageDown', mods = 'CTRL', action = act.DisableDefaultAssignment },
}

-- Finally, return the configuration to wezterm:
return config