-- Hyprland-run windowrule
hl.window_rule({
	name = "move-hyprland-run",
	match = { class = "hyprland-run" },

	move = "20 monitor_h-120",
	float = true,
})

hl.window_rule({
	-- Ignore maximize requests from all apps. You'll probably like this.
	name = "suppress-maximize-events",
	match = { class = ".*" },

	suppress_event = "maximize",
})

hl.window_rule({
	-- Fix some dragging issues with XWayland
	name = "fix-xwayland-drags",
	match = {
		class = "^$",
		title = "^$",
		xwayland = true,
		float = true,
		fullscreen = false,
		pin = false,
	},

	no_focus = true,
})

-- dropdown terminal rules
hl.window_rule({
	name = "dropterm",
	match = { class = "dropterm" },
	float = true,
	workspace = "special:dropterm",
	size = { "monitor_w * 0.85", "monitor_h * 0.65" },
	move = { "(monitor_w - window_w) / 2", 23 },
	opacity = "0.9",
	border_size = 2,
	border_color = "rgb(cba6f7)",
})

-- yazi rules
hl.window_rule({
	name = "yazi",
	match = { class = "yazi" },
	float = true,
	workspace = "special:yazi",
	size = { "monitor_w * 0.88", "monitor_h * 0.86" },
	move = { "(monitor_w - window_w) / 2", "(monitor_h - window_h) / 2" },
	opacity = "0.9",
	animation = "popin 80%",
})

-- swaync rules
hl.layer_rule({
	match = { namespace = "swaync-notification-window" },
	animation = "slide right",
})

hl.layer_rule({
	match = { namespace = "waybar" },
	blur = true,
	ignore_alpha = 0.5,
	animation = "slide",
})
