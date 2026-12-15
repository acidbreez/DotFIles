--------------------------
-- Environment Settings --
--------------------------

-- cursor theme settings
hl.env("XCURSOR_THEME", "gentoo")
hl.env("XCURSOR_SIZE", "26")
hl.env("XCURSOR_PATH", "~/.config/hypr/themes/cursors/")

hl.env("HYPRCURSOR_SIZE", "26")

-- xdg screen portal settings
hl.env("XDG_CURRENT_DESKTOP", "Hyprland")
hl.env("XDG_SESSION_TYPE", "wayland")
hl.env("XDG_SESSION_DESKTOP", "Hyprland")
hl.env("AQ_DRM_DEVICES", "/dev/dri/card0")

-- qt settings
-- hl.env("QT_QPA_PLATFORMTHEME", "qt6cts")
hl.env("QT_QPA_PLATFORM", "wayland")
hl.env("QT_STYLE_OVERRIDE", "adwaita")
