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
		enabled = false,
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
