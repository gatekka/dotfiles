-- https://wiki.hypr.land/configuring/core/autostart/
local programs = require("UserConfigs/UserDefaultPrograms")

local function app(cmd)
	hl.exec_cmd("uwsm app -- " .. cmd)
end

-----------------
--- AUTOSTART ---
-----------------

-- Autostart necessary processes (notification daemons, status bars, etc.)
hl.on("hyprland.start", function()
	-- Autostarting apps to workspaces:
	hl.exec_cmd(programs.terminal, { workspace = "6 silent" })

	hl.exec_cmd("systemctl --user start hyprpolkitagent")

  -- Background programs
  app("hypridle")
  app("syncthing --no-browser")
  app("syncthingtray --single-instance --wait") -- start syncthing tray
  -- app("swaync")
  app("awww-daemon")
  -- app("waybar")
  app("noctalia")
  app("vicinae server")

  -- One-off setup
	hl.exec_cmd("gsettings set org.cinnamon.desktop.default-applications.terminal exec " .. programs.terminal) -- default terminal in Nemo
	hl.exec_cmd("hyprctl setcursor BreezeX-RosePine-Linux 24")
	hl.exec_cmd("wpctl settings --save bluetooth.autoswitch-to-headset-profile false") -- https://wiki.archlinux.org/title/PipeWire#Automatic_profile_selection
	hl.dispatch(hl.dsp.focus({ monitor = 1 })) -- focus main monitor on startup
end)
