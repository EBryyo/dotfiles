-- ~/.config/hypr/config/appearance.lua

hl.config({
	general = {
		gaps_in = 7,
		gaps_out = 14,

		border_size = 0,

		col = {
			active_border = {
				colors = {
					"rgba(81a1c1ff)",
					"rgba(88c0d0ff)",
				},
				angle = 45,
			},

			inactive_border = "rgba(3b4252ff)",
		},

		resize_on_border = true,
		allow_tearing = false,
		layout = "dwindle",
	},

	decoration = {
		rounding = 13,
		rounding_power = 2,

		active_opacity = 1,
		inactive_opacity = 1,

		shadow = {
			enabled = true,
			range = 20,
			render_power = 4,
			color = "rgba(1a1a1aAA)",
		},

		blur = {
			enabled = true,
			size = 5,
			passes = 2,
			vibrancy = 5,
		},
	},

	master = {
		new_status = "master",
	},

	misc = {
		force_default_wallpaper = 1,
		disable_hyprland_logo = false,
	},

	xwayland = {
		force_zero_scaling = true,
	},
})
