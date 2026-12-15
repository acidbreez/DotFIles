----------------------
-- Monitor Settings --
----------------------
hl.monitor({
	output   = "",
	mode	 = "preferred",
	position = "auto",
	scale	 = "1",
})

hl.on("hyprland.start", function()
		hl.exec_cmd("hyprctl setcursor gentoo 26")
end)

hl.config({
   ecosystem = {
	enforce_permissions = true,
   },
})

-- hl.bind("SUPER + Q", hl.dsp.exec_cmd("/usr/bin/alacritty"))

-------------------
-- Version Check --
-------------------
require("modules.version")

--------------------------
-- Environment Settings --
--------------------------
require("modules.env")

---------------------------------
-- Keyboard and mouse settings --
---------------------------------
require("modules.keyboard_mouse")

--------------------------
-- Executable Settings  --
--------------------------
require("modules.exec")

----------------------
-- Window Settings  --
----------------------
require("modules.window")

----------------------
-- General Settings --
----------------------
require("modules.general")

----------------------
-- Load Decorations --
----------------------
require("modules.decorations")

---------------------
-- Load Animations --
---------------------
require("modules.animations")

----------------
-- Load Misc  --
----------------
require("modules.misc")

------------------------
-- Load Key Bindings  --
------------------------
require("modules.key_binding")

----------------------
-- App Permmissions --
----------------------
require("modules.perms")

---------------------
-- Events settings --
---------------------
require("modules.events")
