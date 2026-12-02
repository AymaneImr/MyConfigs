hl.config({
	input = {
		kb_layout = "us",
		kb_variant = "",
		kb_model = "",
		kb_rules = "",
		kb_options = "",
		follow_mouse = 1,
		sensitivity = 0,
		numlock_by_default = true,
		accel_profile = "flat",
		repeat_rate = 25,
		repeat_delay = 400,

		touchpad = {
			natural_scroll = false,
			disable_while_typing = true,
			scroll_factor = 1.0,
			["tap_to_click"] = true,
		},
	},
})

hl.gesture({
	fingers = 3,
	direction = "horizontal",
	action = "workspace",
})
