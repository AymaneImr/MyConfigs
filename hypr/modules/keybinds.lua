local mainMod = "SUPER"

-- terminal
hl.bind(mainMod .. " + RETURN", hl.dsp.exec_cmd("kitty"), { description = "Terminal" })

-- dropdown terminal
hl.bind(mainMod .. " + ALT + RETURN", function()
	hl.dispatch(hl.dsp.exec_cmd("hyprctl clients | grep -q 'class: dropterm' || kitty --class dropterm"))
	hl.dispatch(hl.dsp.workspace.toggle_special("dropterm"))
end, { description = "Dropdown terminal" })

-- browser
hl.bind(mainMod .. " + B", hl.dsp.exec_cmd("brave"), { description = "Browser" })

-- file manager
hl.bind(
	mainMod .. " + E",
	hl.dsp.exec_cmd("pkill -x yazi || kitty --class yazi -e yazi"),
	{ description = "File manager" }
)

-- discord
hl.bind(mainMod .. " + D", hl.dsp.exec_cmd("discord"), { description = "Discord" })

-- rofi: app launcher and clipboard history
hl.bind(
	mainMod .. " + SPACE",
	hl.dsp.exec_cmd("pkill rofi || rofi -show drun -theme " .. "~/.config/rofi/launcher.rasi"),
	{ description = "App launcher" }
)

hl.bind(
	mainMod .. " + V",
	hl.dsp.exec_cmd(
		"pkill rofi || cliphist list | rofi -dmenu -display-columns 2 -p '󰅍' -theme "
			.. "~/.config/rofi/clipboard.rasi"
			.. " | cliphist decode | wl-copy"
	),
	{ description = "Clipboard history" }
)

-- window basics
hl.bind(mainMod .. " + Q", hl.dsp.window.close(), { description = "Close window" })
hl.bind(mainMod .. " + F", hl.dsp.window.float(), { description = "Toggle floating" })
hl.bind(mainMod .. " + K", hl.dsp.window.kill(), { description = "Force kill active window" })
hl.bind("f12", hl.dsp.window.fullscreen(), { description = "Fullscreen" })

-- Move focus
hl.bind(mainMod .. " + left", hl.dsp.focus({ direction = "left" }))
hl.bind(mainMod .. " + right", hl.dsp.focus({ direction = "right" }))
hl.bind(mainMod .. " + up", hl.dsp.focus({ direction = "up" }))
hl.bind(mainMod .. " + down", hl.dsp.focus({ direction = "down" }))

-- mouse: move and resize windows
hl.bind(mainMod .. " + mouse:272", hl.dsp.window.drag(), { mouse = true })
hl.bind(mainMod .. " + mouse:273", hl.dsp.window.resize(), { mouse = true })

-- Example special workspace (scratchpad) (secret workspace)
hl.bind(mainMod .. " + S", hl.dsp.workspace.toggle_special("magic"))
hl.bind(mainMod .. " + SHIFT + S", hl.dsp.window.move({ workspace = "special:magic" }))

-- move between workspaces
for i = 1, 10 do
	local key = i % 10 -- workspace 10 uses the 0 key
	hl.bind(mainMod .. " + " .. key, hl.dsp.focus({ workspace = i }), { description = "Workspace " .. i })
	hl.bind(
		mainMod .. " + SHIFT + " .. key,
		hl.dsp.window.move({ workspace = i, follow = true }),
		{ description = "Move window to " .. i }
	)
end

hl.bind(mainMod .. " + ALT + right", hl.dsp.focus({ workspace = "+1" }), { description = "Next workspace" })
hl.bind(mainMod .. " + ALT + left", hl.dsp.focus({ workspace = "-1" }), { description = "Previous workspace" })
hl.bind(mainMod .. " + mouse_down", hl.dsp.focus({ workspace = "+1" }))
hl.bind(mainMod .. " + mouse_up", hl.dsp.focus({ workspace = "-1" }))

-- volume, mic and brightness keys
hl.bind(
	"XF86AudioRaiseVolume",
	hl.dsp.exec_cmd("wpctl set-volume -l 1 @DEFAULT_AUDIO_SINK@ 5%+"),
	{ locked = true, repeating = true }
)
hl.bind(
	"XF86AudioLowerVolume",
	hl.dsp.exec_cmd("wpctl set-volume @DEFAULT_AUDIO_SINK@ 5%-"),
	{ locked = true, repeating = true }
)
hl.bind("XF86AudioMute", hl.dsp.exec_cmd("wpctl set-mute @DEFAULT_AUDIO_SINK@ toggle"), { locked = true })
hl.bind("XF86AudioMicMute", hl.dsp.exec_cmd("wpctl set-mute @DEFAULT_AUDIO_SOURCE@ toggle"), { locked = true })
hl.bind("XF86MonBrightnessUp", hl.dsp.exec_cmd("brightnessctl -e4 -n2 set 5%+"), { locked = true, repeating = true })
hl.bind("XF86MonBrightnessDown", hl.dsp.exec_cmd("brightnessctl -e4 -n2 set 5%-"), { locked = true, repeating = true })

-- media keys
hl.bind("XF86AudioNext", hl.dsp.exec_cmd("playerctl next"), { locked = true })
hl.bind("XF86AudioPause", hl.dsp.exec_cmd("playerctl play-pause"), { locked = true })
hl.bind("XF86AudioPlay", hl.dsp.exec_cmd("playerctl play-pause"), { locked = true })
hl.bind("XF86AudioPrev", hl.dsp.exec_cmd("playerctl previous"), { locked = true })

-- Toggle: disable all transparency + blur
local flat_mode = false
hl.bind(mainMod .. " + SHIFT + B", function()
	flat_mode = not flat_mode
	if flat_mode then
		hl.config({
			decoration = {
				active_opacity = 1.0,
				inactive_opacity = 1.0,
				blur = { enabled = false },
			},
		})
		hl.exec_cmd("notify-send -t 1500 'Transparency + blur' 'OFF'")
	else
		hl.config({
			decoration = {
				active_opacity = 0.96,
				inactive_opacity = 0.92,
				blur = { enabled = true },
			},
		})
		hl.exec_cmd("notify-send -t 1500 'Transparency + blur' 'ON'")
	end
end)

-- screenshot all
hl.bind(
	mainMod .. " + CTRL_R + A",
	hl.dsp.exec_cmd(
		[[grim /tmp/screenshot.png && wl-copy < /tmp/screenshot.png && cp /tmp/screenshot.png ~/Pictures/Screenshots/$(date +%Y-%m-%d_%H-%M-%S).png]]
	)
)

-- screenshot section
hl.bind(
	mainMod .. " + A",
	hl.dsp.exec_cmd(
		[[grim -g "$(slurp)" /tmp/screenshot.png && wl-copy < /tmp/screenshot.png && cp /tmp/screenshot.png ~/Pictures/Screenshots/$(date +%Y-%m-%d_%H-%M-%S).png]]
	)
)

-- lock screen
hl.bind(mainMod .. " + L", hl.dsp.exec_cmd("loginctl lock-session"))

-- toggle hyprsunset
hl.bind("F10", hl.dsp.exec_cmd("pkill hyprsunset || hyprsunset -t 4500"))

-- notifications menu
hl.bind(mainMod .. " + N", hl.dsp.exec_cmd("swaync-client -t"))

-- toggle waybar
hl.bind(mainMod .. " + CTRL + B", hl.dsp.exec_cmd("pkill waybar || waybar"), { desc = "Toggle waybar" })

-- wallpaper engine
hl.bind(mainMod .. " + W", hl.dsp.exec_cmd("skwd-wall-v2"), { desc = "Toggle wallpaper engine" })

-- shutdown system
hl.bind(mainMod .. " + CTRL + BACKSPACE", hl.dsp.exec_cmd("systemctl poweroff"), { desc = "Shutdown system" })

-- reboot system
hl.bind(mainMod .. " + CTRL + DELETE", hl.dsp.exec_cmd("systemctl reboot"), { desc = "Reboot system" })
