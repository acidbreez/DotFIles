-------------------
-- Exec Settings --
-------------------

hl.on("hyprland.start", function()
    hl.exec_cmd("dbus-update-activation-environment WAYLAND_DISPLAY XDG_CURRENT_DESKTOP")
    hl.exec_cmd("/usr/libexec/polkit-gnome-authentication-agent-1")
    hl.exec_cmd("~/.config/hypr/scripts/xdg-portal-hyprland")
    hl.exec_cmd("hyprpaper")
    hl.exec_cmd("gentoo-pipewire-launcher restart &")    
    hl.exec_cmd("/home/justin/Documents/programming/gtk-layer-shell/taskbar/DoomBar.py > /tmp/pygobject_app.log 2>&1")
--    hl.exec_cmd("blueman-tray &")
end)
