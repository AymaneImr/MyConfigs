hl.config({
	animations = {
		enabled = true,
	},
})

hl.curve("easeOutQuint", { type = "bezier", points = { { 0.23, 1 }, { 0.32, 1 } } })
hl.curve("linear", { type = "bezier", points = { { 0, 0 }, { 1, 1 } } })
hl.curve("quick", { type = "bezier", points = { { 0.15, 0 }, { 0.1, 1 } } })
hl.curve("easeInOut", { type = "bezier", points = { { 0.65, 0 }, { 0.35, 1 } } })

hl.curve("bouncy", { type = "spring", mass = 1, stiffness = 70, damping = 10 })
hl.curve("easy", { type = "spring", mass = 1, stiffness = 238.1191, damping = 24.21279333 })

-- border: color transition speed when the active window changes
hl.animation({ leaf = "border", enabled = true, speed = 5, bezier = "easeOutQuint" })

-- windows: movement and shape of app windows (open, close, drag, resize)
hl.animation({ leaf = "windows", enabled = true, speed = 4, spring = "easy", style = "popin 70%" })

-- fade: opacity changes for windows, shadows, dimming, and layers
hl.animation({ leaf = "fade", enabled = true, speed = 3, bezier = "easeInOut" })

-- layers: open and close style of rofi, bars, and notifications
hl.animation({ leaf = "layers", enabled = true, speed = 5, bezier = "quick", style = "popin 70%" })

-- workspaces: transition style when switching workspaces
hl.animation({ leaf = "workspaces", enabled = true, speed = 4, bezier = "linear", style = "slidefade" })
hl.animation({ leaf = "specialWorkspace", enabled = true, speed = 4, spring = "bouncy", style = "slidevert" })
