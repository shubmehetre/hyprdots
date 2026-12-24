--------------------------------------------------------------------------------
-- Hyprland Lua configuration
-- Converted from the supplied hyprland.conf.
-- Requires Hyprland 0.55+ (native Lua configuration).
--------------------------------------------------------------------------------

----------------
-- MONITORS
----------------

hl.monitor({
    output   = "HDMI-A-2",
    mode     = "2560x1440@59.95",
    position = "0x0",
    scale    = 1,
})

hl.monitor({
    output   = "eDP-1",
    mode     = "1920x1080@60",
    position = "2560x0",
    scale    = 1,
})

----------------
-- MY PROGRAMS
----------------

local terminal    = "ghostty"
local fileManager = "thunar"
local menu        = "wofi --show drun --allow-images --lines=6"
local browser     = "firefox"
local notes       = "obsidian"
local musicplayer = "ncmpcpp"
local rss         = "newsboat"

----------------
-- AUTOSTART
----------------

hl.on("hyprland.start", function()
    hl.exec_cmd("/usr/lib/polkit-gnome/polkit-gnome-authentication-agent-1")
    hl.exec_cmd("waybar")
    hl.exec_cmd("hyprpaper")
    hl.exec_cmd("wl-paste --type text --watch clipman store")
    hl.exec_cmd("mako")
    hl.exec_cmd("kanshi -c ~/.config/kanshi/config")
end)

----------------
-- LOOK AND FEEL
----------------

hl.config({
    general = {
        gaps_in  = 3,
        gaps_out = 10,
        border_size = 2,
        col = {
            active_border = {
                colors = { "rgba(33ccffee)", "rgba(00ff99ee)" },
                angle = 45,
            },
            inactive_border = "rgba(595959aa)",
        },
        resize_on_border = false,
        allow_tearing = false,
        layout = "dwindle",
    },

    cursor = {
        inactive_timeout = 3,
    },

    decoration = {
        rounding = 5,
        rounding_power = 2,
        active_opacity = 1.0,
        inactive_opacity = 1.0,

        shadow = {
            enabled = true,
            range = 4,
            render_power = 3,
            color = "rgba(1a1a1aee)",
        },

        blur = {
            enabled = true,
            size = 3,
            passes = 1,
            vibrancy = 0.1696,
        },
    },

    animations = {
        enabled = true,
    },

    dwindle = {
        preserve_split = true,
    },

    master = {
        new_status = "master",
    },

    misc = {
        force_default_wallpaper = -1,
        disable_hyprland_logo = false,
        focus_on_activate = true,
    },

    input = {
        kb_layout = "us",
        kb_variant = "",
        kb_model = "",
        kb_options = "caps:super",
        kb_rules = "",
        repeat_delay = 300,
        repeat_rate = 40,
        follow_mouse = 1,
        sensitivity = 0.1,

        touchpad = {
            natural_scroll = false,
        },
    },
})

----------------
-- ANIMATIONS
----------------

hl.curve("easeOutQuint", {
    type = "bezier",
    points = { { 0.23, 1 }, { 0.32, 1 } },
})

hl.curve("easeInOutCubic", {
    type = "bezier",
    points = { { 0.65, 0.05 }, { 0.36, 1 } },
})

hl.curve("linear", {
    type = "bezier",
    points = { { 0, 0 }, { 1, 1 } },
})

hl.curve("almostLinear", {
    type = "bezier",
    points = { { 0.5, 0.5 }, { 0.75, 1.0 } },
})

hl.curve("quick", {
    type = "bezier",
    points = { { 0.15, 0 }, { 0.1, 1 } },
})

hl.animation({ leaf = "global",        enabled = true, speed = 10,   bezier = "default" })
hl.animation({ leaf = "border",        enabled = true, speed = 5.39, bezier = "easeOutQuint" })
hl.animation({ leaf = "windows",       enabled = true, speed = 4.79, bezier = "easeOutQuint" })
hl.animation({ leaf = "windowsIn",     enabled = true, speed = 4.1,  bezier = "easeOutQuint", style = "popin 87%" })
hl.animation({ leaf = "windowsOut",    enabled = true, speed = 1.49, bezier = "linear",       style = "popin 87%" })
hl.animation({ leaf = "fadeIn",        enabled = true, speed = 1.73, bezier = "almostLinear" })
hl.animation({ leaf = "fadeOut",       enabled = true, speed = 1.46, bezier = "almostLinear" })
hl.animation({ leaf = "fade",          enabled = true, speed = 3.03, bezier = "quick" })
hl.animation({ leaf = "layers",        enabled = true, speed = 3.81, bezier = "easeOutQuint" })
hl.animation({ leaf = "layersIn",      enabled = true, speed = 4,    bezier = "easeOutQuint", style = "fade" })
hl.animation({ leaf = "layersOut",     enabled = true, speed = 1.5,  bezier = "linear",       style = "fade" })
hl.animation({ leaf = "fadeLayersIn",  enabled = true, speed = 1.79, bezier = "almostLinear" })
hl.animation({ leaf = "fadeLayersOut", enabled = true, speed = 1.39, bezier = "almostLinear" })
hl.animation({ leaf = "workspaces",    enabled = true, speed = 1.94, bezier = "almostLinear", style = "fade" })
hl.animation({ leaf = "workspacesIn",  enabled = true, speed = 1.21, bezier = "almostLinear", style = "fade" })
hl.animation({ leaf = "workspacesOut", enabled = true, speed = 1.94, bezier = "almostLinear", style = "fade" })

----------------
-- INPUT EXTRAS
----------------

hl.gesture({
    fingers = 3,
    direction = "horizontal",
    action = "workspace",
})

-- The original value was written as "-0.e"; normalized to negative zero.
hl.device({
    name = "epic-mouse-v1",
    sensitivity = -0.0,
})

----------------
-- KEYBINDINGS
----------------

local mainMod = "SUPER"
local repeating = { repeating = true }
local locked = { locked = true }
local lockedRepeating = { locked = true, repeating = true }

-- Basic binds
hl.bind(mainMod .. " + Return", hl.dsp.exec_cmd(terminal))
hl.bind(mainMod .. " + equal",  hl.dsp.exec_cmd("pamixer -i 5"), repeating)
hl.bind(mainMod .. " + minus",  hl.dsp.exec_cmd("pamixer -d 5"), repeating)
hl.bind(mainMod .. " + Q",      hl.dsp.window.close())
hl.bind(mainMod .. " + BackSpace", hl.dsp.exec_cmd("wlogout"))
hl.bind(mainMod .. " + V",      hl.dsp.exec_cmd("clipman pick -t wofi --err-on-no-selection && wtype -M ctrl -M shift v"))
hl.bind(mainMod .. " + B",      hl.dsp.exec_cmd("pkill -SIGUSR1 waybar"))
hl.bind(mainMod .. " + SHIFT + BackSpace", hl.dsp.exec_cmd("hyprlock"))

-- Program binds
hl.bind(mainMod .. " + E", hl.dsp.exec_cmd(fileManager))
hl.bind(mainMod .. " + W", hl.dsp.exec_cmd(browser, { workspace = "2 silent" }))
hl.bind(mainMod .. " + M", hl.dsp.exec_cmd("ghostty -e " .. musicplayer))
hl.bind(mainMod .. " + SHIFT + N", hl.dsp.exec_cmd(notes, { workspace = "3 silent" }))
hl.bind(mainMod .. " + SHIFT + R", hl.dsp.exec_cmd("ghostty -e " .. rss, { workspace = "4 silent" }))
hl.bind(mainMod .. " + D", hl.dsp.exec_cmd(menu))
hl.bind("CTRL + ALT + K", hl.dsp.exec_cmd("sh -c '~/.local/bin/open-kali.sh'"))

-- Floating, focus, swapping, and layout
hl.bind(mainMod .. " + SHIFT + space", hl.dsp.window.float({ action = "toggle" }))

hl.bind(mainMod .. " + h", hl.dsp.focus({ direction = "left" }))
hl.bind(mainMod .. " + l", hl.dsp.focus({ direction = "right" }))
hl.bind(mainMod .. " + k", hl.dsp.focus({ direction = "up" }))
hl.bind(mainMod .. " + j", hl.dsp.focus({ direction = "down" }))

hl.bind(mainMod .. " + ALT + h", hl.dsp.window.swap({ direction = "left" }))
hl.bind(mainMod .. " + ALT + l", hl.dsp.window.swap({ direction = "right" }))
hl.bind(mainMod .. " + ALT + k", hl.dsp.window.swap({ direction = "up" }))
hl.bind(mainMod .. " + ALT + j", hl.dsp.window.swap({ direction = "down" }))

hl.bind(mainMod .. " + space", hl.dsp.layout("swapwithmaster"))
hl.bind(mainMod .. " + f", hl.dsp.window.fullscreen({ mode = "fullscreen", action = "toggle" }))

-- Switch workspaces with SUPER + [0-9], and move windows with SUPER + SHIFT + [0-9].
for i = 1, 10 do
    local key = i % 10 -- Workspace 10 uses the 0 key.
    hl.bind(mainMod .. " + " .. key,         hl.dsp.focus({ workspace = i }))
    hl.bind(mainMod .. " + SHIFT + " .. key, hl.dsp.window.move({ workspace = i }))
end

-- Special workspace (scratchpad)
hl.bind(mainMod .. " + S", hl.dsp.workspace.toggle_special("magic"))
hl.bind(mainMod .. " + SHIFT + S", hl.dsp.window.move({ workspace = "special:magic" }))
hl.bind(mainMod .. " + CTRL + S", hl.dsp.window.move({ workspace = "+0" })) -- Return window to current workspace.

-- Scroll through existing workspaces with SUPER + mouse wheel
hl.bind(mainMod .. " + mouse_down", hl.dsp.focus({ workspace = "e+1" }))
hl.bind(mainMod .. " + mouse_up",   hl.dsp.focus({ workspace = "e-1" }))

-- Move/resize windows with SUPER + LMB/RMB and dragging
hl.bind(mainMod .. " + mouse:272", hl.dsp.window.drag(),   { mouse = true })
hl.bind(mainMod .. " + mouse:273", hl.dsp.window.resize(), { mouse = true })

-- Resize the current window (repeating while held)
hl.bind(mainMod .. " + SHIFT + h", hl.dsp.window.resize({ x = -20, y = 0, relative = true }), repeating)
hl.bind(mainMod .. " + SHIFT + l", hl.dsp.window.resize({ x =  20, y = 0, relative = true }), repeating)
hl.bind(mainMod .. " + SHIFT + k", hl.dsp.window.resize({ x =   0, y = -20, relative = true }), repeating)
hl.bind(mainMod .. " + SHIFT + j", hl.dsp.window.resize({ x =   0, y =  20, relative = true }), repeating)

-- Brightness scripts
hl.bind(mainMod .. " + SHIFT + minus", hl.dsp.exec_cmd("~/.local/bin/brightness.sh down"))
hl.bind(mainMod .. " + SHIFT + equal", hl.dsp.exec_cmd("~/.local/bin/brightness.sh up"))

-- Screenshots
hl.bind("Print", hl.dsp.exec_cmd("~/.local/bin/screenshot.sh full"))
hl.bind("SHIFT + F12", hl.dsp.exec_cmd("/home/doom/.local/bin/wofi-screenshot.sh"))

-- Music player controls
hl.bind(mainMod .. " + P",       hl.dsp.exec_cmd("mpc toggle"))
hl.bind(mainMod .. " + period",  hl.dsp.exec_cmd("mpc next"))
hl.bind(mainMod .. " + comma",   hl.dsp.exec_cmd("mpc prev"))
hl.bind(mainMod .. " + bracketright", hl.dsp.exec_cmd("mpc seek +5"), repeating)
hl.bind(mainMod .. " + bracketleft",  hl.dsp.exec_cmd("mpc seek -5"), repeating)

-- Laptop multimedia keys for volume and LCD brightness
hl.bind("XF86AudioRaiseVolume",   hl.dsp.exec_cmd("wpctl set-volume -l 1 @DEFAULT_AUDIO_SINK@ 5%+"), lockedRepeating)
hl.bind("XF86AudioLowerVolume",   hl.dsp.exec_cmd("wpctl set-volume @DEFAULT_AUDIO_SINK@ 5%-"),      lockedRepeating)
hl.bind("XF86AudioMute",          hl.dsp.exec_cmd("wpctl set-mute @DEFAULT_AUDIO_SINK@ toggle"),     lockedRepeating)
hl.bind("XF86AudioMicMute",       hl.dsp.exec_cmd("wpctl set-mute @DEFAULT_AUDIO_SOURCE@ toggle"),    lockedRepeating)
hl.bind("XF86MonBrightnessUp",    hl.dsp.exec_cmd("brightnessctl -e4 -n2 set 5%+"),                   lockedRepeating)
hl.bind("XF86MonBrightnessDown",  hl.dsp.exec_cmd("brightnessctl -e4 -n2 set 5%-"),                   lockedRepeating)

-- Media controls (requires playerctl)
hl.bind("XF86AudioNext",  hl.dsp.exec_cmd("playerctl next"),       locked)
hl.bind("XF86AudioPause", hl.dsp.exec_cmd("playerctl play-pause"), locked)
hl.bind("XF86AudioPlay",  hl.dsp.exec_cmd("playerctl play-pause"), locked)
hl.bind("XF86AudioPrev",  hl.dsp.exec_cmd("playerctl previous"),   locked)

--------------------------
-- WINDOWS AND WORKSPACES
--------------------------

-- Float kitty windows matching both class and title.
hl.window_rule({
    name = "float-kitty",
    match = {
        class = "^(kitty)$",
        title = "^(kitty)$",
    },
    float = true,
})

-- Ignore maximize requests from applications.
hl.window_rule({
    name = "suppress-maximize-events",
    match = { class = ".*" },
    suppress_event = "maximize",
})

-- Fix some dragging issues with XWayland.
hl.window_rule({
    name = "fix-xwayland-drags",
    match = {
        class = "^$",
        title = "^$",
        xwayland = true,
        float = true,
        fullscreen = false,
        pin = false,
    },
    no_initial_focus = true,
})

-- Kali VM fullscreen
hl.window_rule({
    name = "kali-vm-fullscreen",
    match = { title = "^(attckervm on QEMU/KVM)$" },
    fullscreen = true,
    border_size = 0,
})
