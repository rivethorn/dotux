hl.config({
	general = {
		gaps_in = 3,
		gaps_out = 6,
		border_size = 1,

		layout = "dwindle",

		allow_tearing = true,

		col = {
			active_border = "rgba(7aa2f7ee)",   -- tokyo night blue
			inactive_border = "rgba(1d1e2ebb)",  -- tokyo night surface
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
-- Animation Curves (fast, non-bouncy)
--------------------------------------------------------------------------------
hl.curve("linear", { type = "bezier", points = { {0, 0}, {1, 1} } })
hl.curve("easeOut", { type = "bezier", points = { {0.25, 0.1}, {0.25, 1} } })

--------------------------------------------------------------------------------
-- Animation Rules (speed = deciseconds, 100ms each; default bezier = no bounce)
--------------------------------------------------------------------------------
hl.animation({ leaf = "windows", enabled = true, speed = 1, bezier = "default", style = "slide" })
hl.animation({ leaf = "windowsOut", enabled = true, speed = 1, bezier = "default" })
hl.animation({ leaf = "windowsIn", enabled = true, speed = 1, bezier = "default" })
hl.animation({ leaf = "windowsMove", enabled = true, speed = 1, bezier = "default", style = "slide" })
hl.animation({ leaf = "border", enabled = true, speed = 1, bezier = "default" })
hl.animation({ leaf = "fade", enabled = true, speed = 1, bezier = "default" })
hl.animation({ leaf = "fadeDim", enabled = true, speed = 1, bezier = "default" })
hl.animation({ leaf = "workspaces", enabled = true, speed = 1, bezier = "default" })
