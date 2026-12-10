local wezterm = require 'wezterm'
local config = wezterm.config_builder()

-- Set WSL:Ubuntu as the default domain on startup
config.default_domain = 'WSL:Ubuntu'
config.launch_menu = {
  {
    label = 'Windows PowerShell',
    args = { 'powershell.exe', '-NoLogo' },
    domain = { DomainName = 'local' },
  },
}

config.font = wezterm.font('JetBrains Mono', { weight = 'Bold'})
config.font_size = 15.0


config.color_scheme = "rose-pine-moon"

config.window_background_opacity = 0.8
config.macos_window_background_blur = 50
config.hide_tab_bar_if_only_one_tab = true
config.window_decorations = "RESIZE"

return config