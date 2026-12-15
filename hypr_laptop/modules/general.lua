----------------------
-- General Settings --
----------------------
hl.config({
	general = {
	    gaps_in = 1,
	    gaps_out = 0,
	    border_size = 1,
		col = {
		    active_border = {
			   colors = {"rgba(33ccffee)", "rgba(00ff99ee)"},
			   angle = 45,
	    	    },
		    inactive_border = "rgba(595959aa)",
		},

	    layout = "master",

	    allow_tearing = false,

	    snap = {
		enabled = true,
		border_overlap = true,
	    },
	},

	-- dwindle = {
	--    pseudotile = true,
	--    preserve_split = true,
	--},

	master = {
	    new_status = slave,
	    mfact = 0.55,
	    orientation = left,
	},
})
