local wezterm = require("wezterm")
local config = wezterm.config_builder()

config.default_prog = { "powershell.exe", "-NoLogo" }

-- Set WSL:Ubuntu as the default domain on startup
--config.default_domain = 'WSL:Ubuntu'
--[[
config.launch_menu = {
	{
		label = "Windows PowerShell",
		args = { "powershell.exe", "-NoLogo" },
		domain = { DomainName = "local" },
	},
}
--]]

config.font = wezterm.font("JetBrains Mono", { weight = "Bold" })
config.font_size = 14.0

-- config.color_scheme = "rose-pine-moon"
config.color_scheme = "Catppuccin Mocha"

config.window_background_opacity = 0.8
config.hide_tab_bar_if_only_one_tab = true
config.window_decorations = "RESIZE"

return config

