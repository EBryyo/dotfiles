-- ~/.config/hypr/config/startup.lua

local terminal = "kitty"
local fileManager = "nautilus"
local menu = "rofi -show run"

hl.on("hyprland.start", function()
	hl.exec_cmd("/usr/lib/polkit-gnome/polkit-gnome-authentication-agent-1")
	hl.exec_cmd("hyprpaper")
	hl.exec_cmd("waybar")
	hl.exec_cmd("hypridle")
	hl.exec_cmd("qs -c noctalia-shell")
	hl.exec_cmd("dbus-update-activation-environment --systemd WAYLAND_DISPLAY XDG_CURRENT_DESKTOP")
end)

hl.env("XCURSOR_SIZE", "20")
hl.env("HYPRCURSOR_SIZE", "20")

return {
	terminal = terminal,
	fileManager = fileManager,
	menu = menu,
	ipc = "qs -c noctalia-shell ipc call",
}
