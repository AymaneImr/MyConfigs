-- general
hl.config({
	general = {
		gaps_in = 5,
		gaps_out = 10,
		border_size = 1,
		resize_on_border = true,

		col = {
			active_border = "rgb(75, 37, 100)",
			inactive_border = "rgba(45475aaa)",
		},
	},
})

-- decoration
hl.config({
	decoration = {
		active_opacity = 0.96,
		inactive_opacity = 0.92,
		fullscreen_opacity = 1.0,

		dim_inactive = true,
		dim_strength = 0.3,
		dim_special = 0.37,

		rounding = 11,
		rounding_power = 2,

		blur = {
			enabled = true,
			size = 5,
			brightness = 0.8,
			contrast = 1.25,
			noise = 0.1,
			passes = 2,
			popups = true,
			vibrancy = 0.2,
			vibrancy_darkness = 0.2,
			xray = true,
			-- cool variant, but cpu and gpu usage *_*
			-- variant = "drops",
		},

		shadow = {
			enabled = true,
			color = "rgb(36, 32, 40)",
			range = 5,
			render_power = 2,
		},

		wobble = {
			enabled = true,
		},
	},
})

-- TODO: Add custom config per app
-- Active 0.8, inactive 0.8, fullscreen 1.0 regardless of other rules:
--   hl.window_rule({
--    match   = { class = "kitty" },
--    opacity = "0.8 override 0.8 override 1.0 override",
--  })

hl.config({
	layers = {
		allow_new_top_layers_over_existing_fullscreen = true,
	},
})

hl.config({
	cursor = {
		hide_on_key_press = true,
	},
})

-- Misc
hl.config({
	misc = {
		force_default_wallpaper = -1, -- Set to 0 or 1 to disable the anime mascot wallpapers
		disable_hyprland_logo = false, -- If true disables the random hyprland logo / anime girl background. :(
	},
})
