-- This is an example Hyprland Lua config file.
-- Refer to the wiki for more information.
-- https://wiki.hypr.land/Configuring/Start/

-- Please note not all available settings / options are set here.
-- For a full list, see the wiki

-- You can (and should!!) split this configuration into multiple files
-- Create your files separately and then require them like this:
-- require("myColors")

--# ===| Monitors |=== #--

hl.monitor({
    output   = "",
    mode     = "preferred",
    position = "auto",
    scale    = "auto",
})


--# ===| Programs Variables |=== #--

local terminal    = 'kitty'
local browser     = 'flatpak run app.zen_browser.zen'
local fileManager = 'dolphin & kbuildsycoca6'

local menu        = 'rofi -show drun -theme ${HOME}/.config/rofi/themes/app-menu.rasi'
local wallpaper   = 'qs -p ${HOME}/.config/quickshell/Wallpaper/shell.qml'
local scripts     = '${HOME}/.config/scripts/script-selector.sh'
local shutdown    = 'qs -p ${HOME}/.config/quickshell/PowerMenu/shell.qml'

local htop        = 'kitty htop -s Command'

--# ===| AutoStart |=== #--

hl.on("hyprland.start", function ()
    hl.exec_cmd("qs -d -p ./.config/quickshell/Bar/shell.qml")
    hl.exec_cmd("qs -p ${HOME}/.config/quickshell/VolumeOSD/shell.qml")
    hl.exec_cmd("dunst")
    hl.exec_cmd("systemctl") --user start hyprpolkitagent
    hl.exec_cmd("awww-daemon")
    hl.exec_cmd("${HOME}/.config/scripts/awww_randomize.sh ${HOME}/Wallpapers")
    hl.exec_cmd("systemctl --user start hyprpolkitagent")
    hl.exec_cmd("sxhkd")
    hl.exec_cmd("kbuildsycoca6")
end)

--# ===| Enviroment Variables |=== #--

hl.env("XCURSOR_SIZE", "24")
hl.env("HYPRCURSOR_SIZE", "24")

hl.env("XDG_MENU_PREFIX","arch-")
hl.env("QT_QPA_PLATFORM","wayland")
hl.env("QT_QPA_PLATFORMTHEME","qt5ct")
hl.env("QT_STYLE_OVERRIDE","kvantum")

require("theme")

--#  Dwingle  #--
hl.config({
    dwindle = {
        preserve_split = true, -- You probably want this
    },
})

--#  Master  #--
hl.config({
    master = {
        new_status = "master",
    },
})

--# ===| Input |=== #--

hl.config({
    input = {
        kb_layout  = "br",
        kb_variant = "abnt2",
        kb_model   = "",
        kb_options = "",
        kb_rules   = "",

        follow_mouse = 1,

        numlock_by_default = true,
        sensitivity = 0, -- -1.0 - 1.0, 0 means no modification.
    },
})

--#  Devices  #--
hl.device({
    name        = "That Marvo M727",
    sensitivity = 0.5,
})


--#  Misc  #--
hl.config({
    misc = {
        force_default_wallpaper = 0,    -- Set to 0 or 1 to disable the anime mascot wallpapers
        disable_hyprland_logo   = true, -- If true disables the random hyprland logo / anime girl background. :(
    },
})



--# ===| KeyBinds |=== #--


local mainMod = "SUPER" -- Sets "Windows" key as main modifier

hl.bind("SUPER + C", hl.dsp.exec_cmd(terminal))
hl.bind("SUPER + Q", hl.dsp.window.close())
hl.bind("SUPER + W", hl.dsp.exec_cmd(browser))
hl.bind("SUPER + M", hl.dsp.exec_cmd(shutdown))
hl.bind("SUPER + L", hl.dsp.exec_cmd(scripts))
hl.bind("SUPER + E", hl.dsp.exec_cmd(fileManager))
hl.bind("SUPER + V", hl.dsp.window.float({ action = "toggle" }))
hl.bind("SUPER + F", hl.dsp.window.fullscreen({ mode = "fullscreen", action = "toggle" }))
hl.bind("SUPER + SPACE", hl.dsp.exec_cmd(menu))
hl.bind("SUPER + P", hl.dsp.window.pseudo())
hl.bind("PRINT", hl.dsp.exec_cmd("hyprshot -m region"))
hl.bind("SUPER + PRINT", hl.dsp.exec_cmd("hyprshot -m output"))
hl.bind("CTRL + PRINT", hl.dsp.exec_cmd("hyprshot -m region --clipboard-only -s"))
hl.bind("SUPER + CTRL + PRINT", hl.dsp.exec_cmd("hyprshot -m output --clipboard-only -s"))
hl.bind("SUPER + INSERT", hl.dsp.exec_cmd("hyprpicker -anq --radius=98"))
hl.bind("SUPER + O", hl.dsp.exec_cmd("qs -p ${HOME}/.config/quickshell/AudioMixer/shell.qml"))
hl.bind("SUPER + SHIFT + W", hl.dsp.exec_cmd("qs -p ${HOME}/.config/quickshell/WallpaperPicker/shell.qml"))
hl.bind("SUPER + H", hl.dsp.exec_cmd(htop))
hl.bind("SUPER + ALT + W", hl.dsp.exec_cmd(wallpaper))

-- Move focus with mainMod + arrow keys
hl.bind(mainMod .. " + left",  hl.dsp.focus({ direction = "left" }))
hl.bind(mainMod .. " + right", hl.dsp.focus({ direction = "right" }))
hl.bind(mainMod .. " + up",    hl.dsp.focus({ direction = "up" }))
hl.bind(mainMod .. " + down",  hl.dsp.focus({ direction = "down" }))

-- Switch workspaces with mainMod + [0-9]
-- Move active window to a workspace with mainMod + SHIFT + [0-9]
for i = 1, 10 do
    local key = i % 10 -- 10 maps to key 0
    hl.bind(mainMod .. " + " .. key,             hl.dsp.focus({ workspace = i}))
    hl.bind(mainMod .. " + SHIFT + " .. key,     hl.dsp.window.move({ workspace = i }))
    hl.bind(mainMod .. " + ALT + " .. key,       hl.dsp.window.move({ workspace = i , follow = false}))
end

-- Example special workspace (scratchpad)
hl.bind(mainMod .. " + S",         hl.dsp.workspace.toggle_special("magic"))
hl.bind(mainMod .. " + SHIFT + S", hl.dsp.window.move({ workspace = "special:magic" }))

-- Scroll through existing workspaces with mainMod + scroll
hl.bind(mainMod .. " + mouse_down", hl.dsp.focus({ workspace = "e+1" }))
hl.bind(mainMod .. " + mouse_up",   hl.dsp.focus({ workspace = "e-1" }))

-- Move/resize windows with mainMod + LMB/RMB and dragging
hl.bind(mainMod .. " + mouse:272", hl.dsp.window.drag(),   { mouse = true })
hl.bind(mainMod .. " + mouse:273", hl.dsp.window.resize(), { mouse = true })

-- Laptop multimedia keys for volume and LCD brightness
hl.bind("XF86AudioRaiseVolume", hl.dsp.exec_cmd("wpctl set-volume -l 1 @DEFAULT_AUDIO_SINK@ 5%+"), { locked = true, repeating = true })
hl.bind("XF86AudioLowerVolume", hl.dsp.exec_cmd("wpctl set-volume @DEFAULT_AUDIO_SINK@ 5%-"),      { locked = true, repeating = true })
hl.bind("XF86AudioMute",        hl.dsp.exec_cmd("wpctl set-mute @DEFAULT_AUDIO_SINK@ toggle"),     { locked = true, repeating = true })
hl.bind("XF86AudioMicMute",     hl.dsp.exec_cmd("wpctl set-mute @DEFAULT_AUDIO_SOURCE@ toggle"),   { locked = true, repeating = true })
hl.bind("XF86MonBrightnessUp",  hl.dsp.exec_cmd("brightnessctl -e4 -n2 set 5%+"),                  { locked = true, repeating = true })
hl.bind("XF86MonBrightnessDown",hl.dsp.exec_cmd("brightnessctl -e4 -n2 set 5%-"),                  { locked = true, repeating = true })

-- Requires playerctl
hl.bind("XF86AudioNext",  hl.dsp.exec_cmd("playerctl next"),       { locked = true })
hl.bind("XF86AudioPause", hl.dsp.exec_cmd("playerctl play-pause"), { locked = true })
hl.bind("XF86AudioPlay",  hl.dsp.exec_cmd("playerctl play-pause"), { locked = true })
hl.bind("XF86AudioPrev",  hl.dsp.exec_cmd("playerctl previous"),   { locked = true })

-- Ignore maximize requests from all apps. You'll probably like this.
local suppressMaximizeRule = hl.window_rule({
    name  = "suppress-maximize-events",
    match = { class = ".*" },

    suppress_event = "maximize",
})

-- Fix some dragging issues with XWayland
hl.window_rule({
    name  = "fix-xwayland-drags",
    match = {
        class      = "^$",
        title      = "^$",
        xwayland   = true,
        float      = true,
        fullscreen = false,
        pin        = false,
    },

    no_focus = true,
})

-- Hyprland-run windowrule
hl.window_rule({
    name  = "move-hyprland-run",
    match = { class = "hyprland-run" },

    move  = "20 monitor_h-120",
    float = true,
})

hl.window_rule({
    name = "zen-picture-picture",
    match = {
        initial_class = "app.zen_browser.zen",
        initial_title = "Picture-in-Picture"
    },
    float = true,
    pin = true,
    keep_aspect_ratio = true,
    size = {320, 180},
    move = {1020, 20}
})

hl.window_rule({
    name = "blender-file-browser",
    match = {
        initial_class = "blender",
        initial_title = "File Browser"
    },
    float = true,
    center = true,
    size = {640, 480},
})
