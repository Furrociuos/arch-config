-- SOURCE FILES
require("config.global")

require("config.general")
require("config.binds")
require("config.decoration")
require("config.workspaces")
require("config.layouts")
require("config.animations")
require("config.windowrules")
require("config.input")
require("config.cursor")
require("config.monitors")
require("plugins")

-- Managed by the Noctalia cursor plugin - edits here are overwritten.
dofile("/home/furrociuos/.config/hypr/cursor.lua")

-- For Noctalia Color templates
require("noctalia").apply_theme()

-- Autostart
hl.on("hyprland.start", function()
  hl.exec_cmd("noctalia -d")
  hl.exec_cmd("gamepad-osk --daemon")

	hl.exec_cmd("sleep 2s && " .. Discord .. " --start-minimized")
	hl.exec_cmd("motrix", { workspace = "special:download silent" })
  hl.exec_cmd("steam -silent")
  hl.exec_cmd("ferdium")

	hl.exec_cmd("udiskie")
end)
