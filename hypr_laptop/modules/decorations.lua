-------------------------
-- Decorations Config  --
-------------------------
hl.config({
	decoration = {
	    rounding = 5,

	    blur = {
	        enabled = true,
	        size = 4,
	        passes = 1,
		vibrancy = 0.1696,
	    },

	    active_opacity = 1.0,
	    inactive_opacity = 1.0,
	    fullscreen_opacity = 1.0,
    
	    dim_inactive = true,
	    dim_strength = 0.1,
	    dim_special = 0.3,
	    dim_around = 0.5,

	    shadow = {
		enabled = false,
		range = 18,
		render_power = 3,
		-- color = "rgba(187,41,130,0.53)",
		color = "#bb298287",
	    },
	},
})
