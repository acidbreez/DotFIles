---------------------
-- App Permissions --
---------------------

hl.permission({ 
	binary = "/usr/bin/hyprlock", 
	type = "screencopy", 
	mode = "allow", 
})

hl.permission({ 
	binary = "/usr/bin/grim", 
	type = "screencopy", 
	mode = "allow", 
})
