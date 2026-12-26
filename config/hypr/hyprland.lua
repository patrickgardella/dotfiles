-- Monitor
hl.monitor({
	output = "DP-1",
	mode = "3440x1440@144",
	--mode = "preferred",
	-- Pin at 0x0 (not "auto"): the layout origin must be 0,0 or Sunshine's absolute
	-- mouse coords land on the wrong monitor. The gap before HDMI-A-1 at 10000x0
	-- also stops the physical mouse from wandering onto the dummy screen.
	position = "0x0",
	scale = 1,
})

-- Dummy Monitor
hl.monitor({
	output = "HDMI-A-1",
	mode = "1440x900@60",
	position = "10000x0",
	scale = 1,
})

-- Pin the workspace to the right monitor
hl.workspace_rule({ workspace = "10", monitor = "HDMI-A-1", default = true, persistent = true })
hl.workspace_rule({ workspace = "1", monitor = "DP-1", default = true })
hl.workspace_rule({ workspace = "2", monitor = "DP-1", default = true })
hl.workspace_rule({ workspace = "3", monitor = "DP-1", default = true })
hl.workspace_rule({ workspace = "4", monitor = "DP-1", default = true })
hl.workspace_rule({ workspace = "5", monitor = "DP-1", default = true })

-- Autostart
hl.on("hyprland.start", function()
	-- hl.exec_cmd("waybar")
	hl.exec_cmd("systemctl --user restart waybar.service")
	hl.exec_cmd("hyprpaper")
	hl.exec_cmd("hypridle")
	hl.exec_cmd("nm-applet")
	hl.exec_cmd("blueman-applet")
	hl.exec_cmd("/usr/lib/hyprpolkitagent/hyprpolkitagent")
	hl.exec_cmd(os.getenv("HOME") .. "/.config/hypr/scripts/wallpaper-cycle.sh")
	hl.exec_cmd("mako")
	hl.exec_cmd("gnome-keyring-daemon --start --components=secrets")
	hl.exec_cmd("udiskie --automount --notify --tray")
	-- Start with focus on the physical monitor, not the dummy HDMI one
	-- (otherwise launched windows open on a screen nobody can see).
	hl.exec_cmd([[hyprctl dispatch 'hl.dsp.focus({ monitor = "DP-1" })']])
	-- hl.exec_cmd("sunshine")
end)

-- Input
hl.config({
	input = {
		kb_layout = "us",
		kb_variant = "",
		kb_model = "",
		kb_options = "",
		numlock_by_default = true,
		natural_scroll = true,
		touchpad = {
			natural_scroll = true,
			disable_while_typing = true,
			tap_to_click = false,
			clickfinger_behavior = false,
		},
	},
	misc = {
		disable_splash_rendering = true,
	},
})

-- Look and feel
hl.config({
	general = {
		gaps_in = 5,
		gaps_out = 10,
		border_size = 2,
		col = {
			active_border = { colors = { "rgba(33ccffee)", "rgba(00ff99ee)" }, angle = 45 },
			inactive_border = "rgba(595959aa)",
		},
		layout = "dwindle",
	},
	decoration = {
		rounding = 10,
		dim_inactive = true,
		dim_strength = 0.2,
		blur = {
			enabled = true,
			size = 3,
			passes = 1,
			new_optimizations = true,
			xray = true,
		},
		shadow = {
			enabled = true,
			range = 8,
			render_power = 3,
			color = "rgba(000000ee)",
		},
	},
	dwindle = {
		force_split = 0,
		preserve_split = true,
		smart_split = true,
	},
})

-- Animations
hl.config({
	animations = {
		enabled = true,
	},
})

hl.curve("easeOutQuint", { type = "bezier", points = { { 0.23, 1 }, { 0.32, 1 } } })
hl.curve("easeInOutCubic", { type = "bezier", points = { { 0.65, 0.05 }, { 0.36, 1 } } })
hl.curve("linear", { type = "bezier", points = { { 0, 0 }, { 1, 1 } } })

hl.animation({ leaf = "global", enabled = true, speed = 10, bezier = "default" })
hl.animation({ leaf = "border", enabled = true, speed = 5.4, bezier = "easeOutQuint" })
hl.animation({ leaf = "windowsIn", enabled = true, speed = 4.1, bezier = "easeOutQuint", style = "popin 87%" })
hl.animation({ leaf = "windowsOut", enabled = true, speed = 1.5, bezier = "linear", style = "popin 87%" })
hl.animation({ leaf = "windowsMove", enabled = true, speed = 3, bezier = "easeOutQuint", style = "slide" })
hl.animation({ leaf = "fadeIn", enabled = true, speed = 1.7, bezier = "easeOutQuint" })
hl.animation({ leaf = "fadeOut", enabled = true, speed = 1.5, bezier = "linear" })
hl.animation({ leaf = "layersIn", enabled = true, speed = 4, bezier = "easeOutQuint", style = "fade" })
hl.animation({ leaf = "layersOut", enabled = true, speed = 1.5, bezier = "linear", style = "fade" })
hl.animation({ leaf = "workspaces", enabled = true, speed = 3, bezier = "easeOutQuint", style = "slidefade 20%" })
hl.animation({ leaf = "zoomFactor", enabled = true, speed = 7, bezier = "easeOutQuint" })

-- Window rules
hl.window_rule({
	name = "float-dialogs",
	match = { class = "(pavucontrol|Nm-connection-editor|file-roller)" },
	float = true,
	center = true,
})

hl.window_rule({
	name = "float-filemanager",
	match = { class = "pcmanfm-qt" },
	float = true,
	center = true,
	size = { 600, 800 },
	max_size = { 900, 800 },
})

hl.window_rule({
	name = "float-1password",
	match = { class = "1password" },
	float = true,
	center = true,
	size = { 600, 800 },
	max_size = { 900, 800 },
})

hl.window_rule({
	name = "float-steam",
	match = { class = "^[Ss]team" },
	float = true,
	center = true,
})

hl.window_rule({
	name = "vmware-workspace",
	match = { class = "^[Vv]mware" },
})

hl.window_rule({
	name = "pip",
	match = { title = "Picture-in-Picture" },
	float = true,
	pin = true,
})

-- Environment
hl.env("XCURSOR_THEME", "Bibata-Modern-Classic")
hl.env("XCURSOR_SIZE", "24")

-- Keybinds
local mainMod = "SUPER"
hl.bind(mainMod .. " + B", hl.dsp.exec_cmd("google-chrome-stable --new-window"))
hl.bind(mainMod .. " + E", hl.dsp.exec_cmd("pcmanfm-qt"))
--hl.bind(mainMod .. " + F", hl.dsp.window.fullscreen())
hl.bind(mainMod .. " + G", hl.dsp.window.float({ action = "toggle" }))
hl.bind(mainMod .. " + H", hl.dsp.exec_cmd("hyprlauncher"))
hl.bind(mainMod .. " + J", hl.dsp.layout("togglesplit"))
hl.bind(mainMod .. " + L", hl.dsp.exec_cmd("hyprlock"))
hl.bind(mainMod .. " + M", hl.dsp.exit())
hl.bind(mainMod .. " + R", hl.dsp.exec_cmd("rofi -show drun"))
hl.bind(mainMod .. " + S", hl.dsp.exec_cmd('grim -g "$(slurp)" ~/Pictures/screenshot-$(date +%F-%T).png'))
hl.bind(mainMod .. " + Q", hl.dsp.window.close())
hl.bind(mainMod .. " + W", hl.dsp.exec_cmd(os.getenv("HOME") .. "/.config/hypr/scripts/wallpaper-cycle.sh"))
hl.bind(mainMod .. " + SHIFT + R", hl.dsp.exec_cmd("systemctl --user restart waybar"))
hl.bind(mainMod .. " + Escape", hl.dsp.exec_cmd("wlogout"))
hl.bind(mainMod .. " + Return", hl.dsp.exec_cmd("command -v ghostty >/dev/null 2>&1 && exec ghostty || exec foot"))

-- Brightness
hl.bind("XF86MonBrightnessUp", hl.dsp.exec_cmd("brightnessctl set +5%"))
hl.bind("XF86MonBrightnessDown", hl.dsp.exec_cmd("brightnessctl set 5%-"))
hl.bind(mainMod .. " + F5", hl.dsp.exec_cmd("brightnessctl set +5%"))
hl.bind(mainMod .. " + F6", hl.dsp.exec_cmd("brightnessctl set 5%-"))

-- Workspace switching
for i = 1, 9 do
	hl.bind(mainMod .. " + " .. i, hl.dsp.focus({ workspace = i }))
	hl.bind(mainMod .. " + SHIFT + " .. i, hl.dsp.window.move({ workspace = i }))
end

-- Workspace switching for dummy monitor
hl.bind(mainMod .. " + ALT + " .. 0, hl.dsp.focus({ workspace = 10 }))
hl.bind(mainMod .. " + ALT + " .. 1, hl.dsp.focus({ workspace = 11 }))
hl.bind(mainMod .. " + ALT + " .. 2, hl.dsp.focus({ workspace = 12 }))
hl.bind(mainMod .. " + ALT + SHIFT + " .. 0, hl.dsp.window.move({ workspace = 10 }))
hl.bind(mainMod .. " + ALT + SHIFT + " .. 1, hl.dsp.window.move({ workspace = 11 }))
hl.bind(mainMod .. " + ALT + SHIFT + " .. 2, hl.dsp.window.move({ workspace = 12 }))

hl.bind(mainMod .. " + LEFT", hl.dsp.window.move({ direction = "l" }))
hl.bind(mainMod .. " + RIGHT", hl.dsp.window.move({ direction = "r" }))
hl.bind(mainMod .. " + UP", hl.dsp.window.move({ direction = "u" }))
hl.bind(mainMod .. " + DOWN", hl.dsp.window.move({ direction = "d" }))

hl.bind("ALT + LEFT", hl.dsp.focus({ direction = "l" }))
hl.bind("ALT + RIGHT", hl.dsp.focus({ direction = "r" }))
hl.bind("ALT + UP", hl.dsp.focus({ direction = "u" }))
hl.bind("ALT + DOWN", hl.dsp.focus({ direction = "d" }))

hl.bind(mainMod .. " + mouse:272", hl.dsp.window.drag(), { mouse = true })
hl.bind(mainMod .. " + mouse:273", hl.dsp.window.resize(), { mouse = true })

-- Scratchpad
hl.bind(mainMod .. " + grave", hl.dsp.workspace.toggle_special("scratchpad"))
