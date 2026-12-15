hl.config({
	general = {
		gaps_in = 3,
		gaps_out = 6,
		border_size = 1,

		layout = "dwindle",

		allow_tearing = true,

		col = {
			active_border = "rgba(ba8bafee)",
			inactive_border = "rgba(505050bb)",
		},
	},

	dwindle = {
		preserve_split = true,
	},

	animations = {
		enabled = true,
	},

	decoration = {
		dim_inactive = true,
		dim_strength = 0.2,
		-- active_opacity = 0.95,
        inactive_opacity = 0.85,
        blur = {
			-- enabled = false,
            passes = 2,
            noise = 0.2,
        },
		rounding = 10,
	},

	misc = {
		disable_hyprland_logo = true,
		disable_splash_rendering = true,
		disable_scale_notification = true,
		focus_on_activate = true,
		anr_missed_pings = 3,
		on_focus_under_fullscreen = 1,
	},
})

--------------------------------------------------------------------------------
-- Animation Curves (famous "Smooth" set — mylinuxforwork dotfiles)
--------------------------------------------------------------------------------
hl.curve("overshot", { type = "bezier", points = { {0.05, 0.9}, {0.1, 1.05} } })
hl.curve("easeOutExpo", { type = "bezier", points = { {0.16, 1}, {0.3, 1} } })
hl.curve("easeOutBack", { type = "bezier", points = { {0.34, 1.56}, {0.64, 1} } })
hl.curve("easeInBack", { type = "bezier", points = { {0.36, 0}, {0.66, -0.56} } })
hl.curve("easeInOutBack", { type = "bezier", points = { {0.68, -0.6}, {0.32, 1.6} } })

--------------------------------------------------------------------------------
-- Animation Rules
--------------------------------------------------------------------------------
hl.animation({ leaf = "windows", enabled = true, speed = 3, bezier = "overshot", style = "slide" })
hl.animation({ leaf = "windowsOut", enabled = true, speed = 100, bezier = "easeOutExpo" })
hl.animation({ leaf = "windowsIn", enabled = true, speed = 7, bezier = "easeOutBack" })
hl.animation({ leaf = "windowsMove", enabled = true, speed = 6, bezier = "easeInOutBack", style = "slide" })
hl.animation({ leaf = "border", enabled = true, speed = 5, bezier = "default" })
hl.animation({ leaf = "fade", enabled = true, speed = 5, bezier = "easeOutBack" })
hl.animation({ leaf = "fadeDim", enabled = true, speed = 5, bezier = "easeOutBack" })
hl.animation({ leaf = "workspaces", enabled = true, speed = 10, bezier = "easeOutExpo" })
