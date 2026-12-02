-- ~/.config/hypr/config/keybinds.lua

local cfg = require("config.startup")

local terminal = cfg.terminal
local fileManager = cfg.fileManager
local ipc = cfg.ipc

local mainMod = "SUPER"

--------------------------------------------------
-- Applications
--------------------------------------------------

hl.bind(mainMod .. " + Return", hl.dsp.exec_cmd(terminal))

hl.bind(mainMod .. " + E", hl.dsp.exec_cmd(fileManager))

hl.bind(mainMod .. " + D", hl.dsp.exec_cmd(ipc .. " launcher toggle"))

hl.bind(mainMod .. " + X", hl.dsp.exec_cmd(ipc .. " controlCenter toggle"))

hl.bind(mainMod .. " + Comma", hl.dsp.exec_cmd(ipc .. " settings toggle"))

hl.bind(mainMod .. " + J", hl.dsp.exec_cmd("pw-play ~/Downloads/johnny-test-whip-crack.mp3"))

--------------------------------------------------
-- Window management
--------------------------------------------------

hl.bind(mainMod .. " + SHIFT + Q", hl.dsp.window.close())

hl.bind(
	mainMod .. " + M",
	hl.dsp.exec_cmd("command -v hyprshutdown >/dev/null 2>&1 && hyprshutdown || hyprctl dispatch exit")
)

hl.bind(
	mainMod .. " + Space",
	hl.dsp.exec_cmd(
		'hyprctl --batch "dispatch togglefloating; dispatch resizeactive exact 50% 90%; dispatch centerwindow"'
	)
)

hl.bind(mainMod .. " + F", hl.dsp.window.fullscreen())

hl.bind(mainMod .. " + W", hl.dsp.exec_cmd("pkill waybar || waybar"))

hl.bind(mainMod .. " + L", hl.dsp.exec_cmd("hyprlock"))

--------------------------------------------------
-- Noctalia Clipper
--------------------------------------------------

--------------------------------------------------
-- Focus
--------------------------------------------------

hl.bind(mainMod .. " + Left", hl.dsp.focus({ direction = "l" }))
hl.bind(mainMod .. " + Right", hl.dsp.focus({ direction = "r" }))
hl.bind(mainMod .. " + Up", hl.dsp.focus({ direction = "u" }))
hl.bind(mainMod .. " + Down", hl.dsp.focus({ direction = "d" }))

--------------------------------------------------
-- Workspaces
--------------------------------------------------

for i = 1, 9 do
	hl.bind(mainMod .. " + " .. i, hl.dsp.focus({ workspace = i }))
end

hl.bind(mainMod .. " + 0", hl.dsp.focus({ workspace = 10 }))

for i = 1, 9 do
	hl.bind(mainMod .. " + SHIFT + " .. i, hl.dsp.window.move({ workspace = tostring(i) }))
end

hl.bind(mainMod .. " + SHIFT + 0", hl.dsp.window.move({ workspace = 10 }))

--------------------------------------------------
-- Special workspace
--------------------------------------------------

hl.bind(mainMod .. " + S", hl.dsp.workspace.toggle_special("magic"))

hl.bind(mainMod .. " + SHIFT + S", hl.dsp.window.move({ workspace = "special:magic" }))

--------------------------------------------------
-- Screenshots
--------------------------------------------------

--------------------------------------------------
-- Workspace scrolling
--------------------------------------------------

--------------------------------------------------
-- Mouse
--------------------------------------------------

-- hl.bindm(mainMod .. " + mouse:272", hl.dsp.movewindow())

-- hl.bindm(mainMod .. " + mouse:273", hl.dsp.resizewindow())

--------------------------------------------------
-- Volume
--------------------------------------------------

hl.bindel("XF86AudioRaiseVolume", hl.dsp.exec_cmd("wpctl set-volume -l 1 @DEFAULT_AUDIO_SINK@ 5%+"))

hl.bindel("XF86AudioLowerVolume", hl.dsp.exec_cmd("wpctl set-volume @DEFAULT_AUDIO_SINK@ 5%-"))

hl.bindel("XF86AudioMute", hl.dsp.exec_cmd("wpctl set-mute @DEFAULT_AUDIO_SINK@ toggle"))

hl.bindel("XF86AudioMicMute", hl.dsp.exec_cmd("wpctl set-mute @DEFAULT_AUDIO_SOURCE@ toggle"))

--------------------------------------------------
-- Brightness
--------------------------------------------------

hl.bindel("XF86MonBrightnessUp", hl.dsp.exec_cmd("brightnessctl -e4 -n2 set 5%+"))

hl.bindel("XF86MonBrightnessDown", hl.dsp.exec_cmd("brightnessctl -e4 -n2 set 5%-"))

--------------------------------------------------
-- Media
--------------------------------------------------

hl.bindl("XF86AudioNext", hl.dsp.exec_cmd("playerctl next"))

hl.bindl("XF86AudioPause", hl.dsp.exec_cmd("playerctl play-pause"))

hl.bindl("XF86AudioPlay", hl.dsp.exec_cmd("playerctl play-pause"))

hl.bindl("XF86AudioPrev", hl.dsp.exec_cmd("playerctl previous"))
