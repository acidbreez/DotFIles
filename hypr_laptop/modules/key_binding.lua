---------------
-- Programs  --
---------------

local terminal = "/usr/bin/alacritty"
-- local fileManager = "/usr/bin/thunar" 
local fileManager = "/usr/bin/alacritty -e nnn"
local menu = "wofi --show drun"
local internet = "/usr/bin/brave-browser-stable %U -password-store=basic"
local photoshop = "/usr/bin/gimp"
local camera = "/usr/bin/darktable"
local btop = "/usr/bin/alacritty -T btop -e /usr/bin/btop"
local calculator = "/usr/bin/gnome-calculator"
local record = "~/.config/hypr/scripts/screen_record.sh"
local record_stop = "pkill wf-recorder"

-----------------
-- Key Mapping --
-----------------

-- Reboot
-- hl.bind("SUPER + Power", hl.dsp.exec_cmd("loginctl reboot"))

-- Screenshots
hl.bind("Print", hl.dsp.exec_cmd("hyprshot -m region"))

-- Laptop Lid Switch
hl.bind("switch:on:Lid Switch", function()
    hl.dsp.exec_cmd('hyprctl keyword monitor "eDP-1, disable"')
end, { locked = true })

hl.bind("switch:off:Lid Switch", function()
    hl.dsp.exec_cmd('hyprctl keyword monitor "eDP-1, 1366x768, 0x0, 1"')
end, { locked = true })

hl.bind("ALT + F4", hl.dsp.window.close())
hl.bind("ALT + F9", hl.dsp.exec_cmd("hyprlock"))
hl.bind("ALT_L + TAB", hl.dsp.window.cycle_next(), { repeating = true })

-- hl.bind("SUPER + TAB", function ()
--     local layouts     = { "scrolling", "dwindle", "master", "monocle" }
--     local workspace   = hl.get_active_workspace()
--	if hl.get_active_special_workspace() then
--		workspace = hl.get_active_special_workspace()
--	end

--    local next_layout = "dwindle"

--    if not workspace then
--        return
--    end

--    for i = 1, #layouts do
--        if layouts[i] == workspace.tiled_layout then
--            local next_layout_idx = (i % #layouts) + 1
--            next_layout = layouts[next_layout_idx]
--            break
--        end
--    end

--	if workspace.special then
--		hl.workspace_rule({ workspace = tostring(workspace.name), layout = next_layout })
--	else
--		hl.workspace_rule({ workspace = tostring(workspace.id), layout = next_layout })
--	end
--end)

hl.bind("SUPER + SHIFT + right", hl.dsp.window.resize({x = 100, y = 0}))
hl.bind("SUPER + SHIFT + left", hl.dsp.window.resize({x = -100, y = 0}))
hl.bind("SUPER + SHIFT + up", hl.dsp.window.resize({x = 0, y = -100}))
hl.bind("SUPER + SHIFT + down", hl.dsp.window.resize({x = 0, y = 100}))

hl.bind("SUPER + F7", hl.dsp.exec_cmd("~/.config/hypr/scripts/bluetooth_toggle.sh"))

hl.bind("SUPER + A", hl.dsp.exec_cmd("internet --new-window 'https://music.apple.com/ca/home"))
hl.bind("SUPER + B", hl.dsp.exec_cmd(btop))
hl.bind("SUPER + C", hl.dsp.exec_cmd("/usr/bin/cider"))
hl.bind("SUPER + D", hl.dsp.exec_cmd(camera))
hl.bind("SUPER + E", hl.dsp.exec_cmd(fileManager))
hl.bind("SUPER + F", hl.dsp.window.float({ action = "toggle" }, { repeating = true }))
hl.bind("SUPER + G", function()
    local game_mode = (hl.get_config("animations.enabled") == false)
    
    if game_mode then
	hl.exec_cmd("hyprctl reload")
	return
    end

    hl.config({
	general = {
	    gaps_in = 0, gaps_out = 0, -- Disable gaps
	    border_size = 0,
	},

	animations = {
	    enabled = false -- Disable animations
	},

	decoration = {
	    shadow = { enabled = false },
	    blur = { enabled = false },
	    rounding = 0,
	},
    })
end)
--hl.bind("SUPER + H", hl.dsp.exec_cmd(""))
hl.bind("SUPER + I", hl.dsp.exec_cmd(photoshop))
hl.bind("SUPER + J", hl.dsp.layout("layoutmsg, togglesplit")) -- dwindle
--hl.bind("SUPER + K", )
hl.bind("SUPER + L", hl.dsp.exec_cmd("wlogout -l ~/.config/wlogout/layout -C ~/.config/wlogout/style.css -b 4 -n -c 15 -T 350 -B 340 -L 475 -R 475"))
hl.bind("SUPER + M", hl.dsp.exec_cmd("wpctl set-mute @DEFAULT_AUDIO_SOURCE@ toggle ")) -- Mute Microphone
hl.bind("SUPER + N", hl.dsp.exec_cmd("hyprctl dispatch exit"))
--hl.bind("SUPER + O", )
-- hl.bind("SUPER + P", pseudo, ) -- dwindle
hl.bind("SUPER + Q", hl.dsp.exec_cmd(terminal))
hl.bind("SUPER + R", function()
    hl.dispatch(hl.dsp.exec_cmd(record))
    hl.dispatch(hl.dsp.exec_cmd(record_stop))
end)
--hl.bind("SUPER + T", hl.dsp.exec_cmd("vncviewer"))
--hl.bind("SUPER + U", )
hl.bind("SUPER + V", hl.dsp.exec_cmd("virt-manager"))
hl.bind("SUPER + W", hl.dsp.exec_cmd(internet))
hl.bind("SUPER + X", hl.dsp.exec_cmd("vscodium"))
--hl.bind("SUPER + Y", hl.dsp.exec_cmd("hyprshade toggle vibrance"))
--hl.bind("SUPER + Z", hl.dsp.exec_cmd("hyprshade toggle blue-light-filter"))
hl.bind("SUPER + Z", hl.dsp.exec_cmd("pkill -f DoomBar.py && /home/justin/Documents/programming/gtk-layer-shell/taskbar/DoomBar.py"))

hl.bind("SUPER + KP_Enter", hl.dsp.exec_cmd(calculator))

-- Speaker Volume Controls
hl.bind("SUPER + F3", hl.dsp.exec_cmd("~/.config/hypr/scripts/volume_manager.sh --inc"), { repeating = true })
hl.bind("SUPER + F2", hl.dsp.exec_cmd("~/.config/hypr/scripts/volume_manager.sh --dec"), { repeating = true })
hl.bind("SUPER + F1", hl.dsp.exec_cmd("~/.config/hypr/scripts/volume_manager.sh --mute"), { repeating = true }) -- Mute Speakers
hl.bind("CTRL + F3", hl.dsp.exec_cmd("wpctl set-volume @DEFAULT_AUDIO_SINK@ 5%+"), { repeating = true })
hl.bind("CTRL + F2", hl.dsp.exec_cmd("wpctl set-volume @DEFAULT_AUDIO_SINK@ 5%-"), { repeating = true })

-- Screen Brightness
hl.bind("SUPER + F4", hl.dsp.exec_cmd("~/.config/hypr/scripts/backlight.sh --dec"), { repeating = true })
hl.bind("SUPER + F5", hl.dsp.exec_cmd("~/.config/hypr/scripts/backlight.sh --inc"), { repeating = true })

-- Move focus with mainMod + arrow keys
hl.bind("SUPER + left", hl.dsp.focus({ direction = "left" }))
hl.bind("SUPER + right", hl.dsp.focus({ direction = "right" }))
hl.bind("SUPER + up", hl.dsp.focus({ direction = "up" }))
hl.bind("SUPER + down", hl.dsp.focus({ direction = "down" }))

-- Switch workspaces with mainMod + [0-9]
for i = 1, 10 do
    local key = i % 10
    hl.bind("SUPER + " .. key, hl.dsp.focus({ workspace = i })) -- Switch to workspace
    hl.bind("SUPER + SHIFT + " .. key, hl.dsp.window.move({ workspace = i })) -- move active app to workspace
end

-- Example special workspace (scratchpad)
hl.bind("SUPER + S", hl.dsp.workspace.toggle_special("magic"))
hl.bind("SUPER + SHIFT + S", hl.dsp.window.move({ workspace = "special:magic" }))

-- Scroll through existing workspaces with mainMod + scroll
hl.bind("SUPER + mouse_down", hl.dsp.focus({ workspace = "e+1" }))
hl.bind("SUPER + mouse_up", hl.dsp.focus({ workspace = "e-1" }))

-- Move/resize windows with mainMod + LMB/RMB and dragging
hl.bind("SUPER + mouse:272", hl.dsp.window.drag(), { mouse = true })
hl.bind("SUPER + mouse:273", hl.dsp.window.resize(), { mouse = true })
