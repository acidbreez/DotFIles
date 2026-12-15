---------------------
-- Window Settings --
---------------------

-- Window Opacity Settings
hl.window_rule({
    name = "Opacity",
    match = {
	class = ".*",
    },
    opacity = 1.0, 0.8,
})
  
-- Window Shadows
-- No shadow for tiled windows
hl.window_rule({
    name = "No Shadow",
    match = {
	class = ".*",
    },
    float = true,
    no_shadow = true,
})

-- Set PyQt-Taskbar settings
hl.window_rule({
    name = "PyQt-Taskbar",
    match = {
	class = "^(PyQt-Taskbar)"
    },
    
    move = "0 740",

    no_shadow = true,
    rounding = 0,
    no_focus = true,
    no_initial_focus = true,
})

hl.layer_rule({
    name = "PyQt-Taskbar",
    match = {
	namespace = "^(PyQt-Taskbar)$"
    },

    blur = false,
})

-- Notifications 
-- layerrule {
--    name = notifications
--    match:namespace = notifications
-- }

-- PAVUControl location and size settings
hl.window_rule({
    name = "PavuControl",
    match = {
	class = "^(org.pulseaudio.pavucontrol)",
    },
    float = true,
    size = { 400, 400 },
    move = { 964, 341 },
})

-- Blueman Manager
hl.window_rule({
    name = "Bluetooth",
    match = {
	class = "blueman-manager",
    },
    float = true,
    size = { 552, 404 },
    move = { 813, 336 },
})

-- brave Browser settings
hl.window_rule({ 
     name = "Brave-Browser", 
     match = {
	  class = "brave-browser",
     }, 
     idle_inhibit = "fullscreen",
     border_size = 0,
     float = false,
})

-- VirtMachine
--windowrule {
--    name =  Locate ISO 
--    match:class =  Locate ISO media volume 
--    center = true
--}

-- FreeCAD Settings
--windowrule = maximize, class:^(FreeCAD) title:^(FreeCAD)
--windowrule = center, class:^(FreeCAD)$ title:(.*)(FreeCAD*)
--windowrule = size 594 413, class:^(FreeCAD)$ title:(.*)(FreeCAD*)
--windowrule = stayfocused, class: ^(FreeCAD)$ title:(.*)(FreeCAD*)
--windowrule = workspace 5 silent, class:^(FreeCAD)$ title:^(FreeCAD)

-- Alacritty Settings
hl.window_rule({
    name = "Alacritty", 
    match = {
	class = "Alacritty",
    }, 
    opacity = 0.9, 0.8,
    idle_inhibit = "always",
    float = false,
})

-- Btop Settings
--windowrule { 
--    name =  Btop 
--    match:class =  Alacritty 
--    match:title =  btop 
--    float = true
--    size = 655 740
--    move = 714 1
--}

-- Cider Settings
--windowrule {
--    name =  Cider 
--    match:class =  Cider 
--    match:workspace = 7
--} 

-- TigerVNC Settings
--windowrule {
--    name =  VNCviewer 
--    match:class =  Vncviewer 
--    match:title =  VNC Viewer: Connection Details 
--    move = 475 275
--    workspace = 4
--    center = true
--}

-- wLogout Settings
--layerrule = blur, ^(wlogout)$
