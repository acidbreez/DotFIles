-------------------------------
-- Keyboard and Mouse Config --
-------------------------------

hl.config({
	input = {
	    kb_layout = "us",
	    kb_variant = "",
	    kb_model = "",
	    kb_options = "",
	    kb_rules = "",

	    follow_mouse = 1,

	    touchpad = {
	        natural_scroll = false,
	        disable_while_typing = true,
	    },

	    sensitivity = 0.25, -- -1.0 - 1.0, 0 means no modification.
	},
})

hl.gesture({
	fingers = 3,
	direction = "horizontal",
	action = "workspace"
})

hl.device({
	name 	    = "elan1300",
	sensitivity = -1.0,
})
