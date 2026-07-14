-- Vars
bar = "waybar"
browser = "firefox"
menu = "hyprlauncher"
terminal = "alacritty"

-- Autostart
hl.on("hyprland.start", function() hl.exec_cmd(bar) end)

-- Binds
---- Launchers
hl.bind("SUPER + B", hl.dsp.exec_cmd(browser))
hl.bind("SUPER + R", hl.dsp.exec_cmd(menu))
hl.bind("SUPER + T", hl.dsp.exec_cmd(terminal))

---- Window
hl.bind("SUPER + Q", hl.dsp.window.close({}))
hl.bind(
    "SUPER + F", 
    hl.dsp.window.fullscreen({ 
        mode = "maximized", 
        action = "toggle",
    })
)
hl.bind(
    "SUPER + SHIFT + F", 
    hl.dsp.window.fullscreen({ 
        action = "toggle",
    })
)
hl.bind("SUPER + K", hl.dsp.window.cycle_next({ next = true }))
hl.bind("SUPER + J", hl.dsp.window.cycle_next({ next = false }))
hl.bind("SUPER + SHIFT + K", hl.dsp.window.swap({ next = true }))
hl.bind("SUPER + SHIFT + j", hl.dsp.window.swap({ prev = true}))
hl.bind("SUPER + SHIFT + L", hl.dsp.window.move({ workspace = "+1"}))
hl.bind("SUPER + SHIFT + H", hl.dsp.window.move({ workspace = "-1"}))
for i = 1, 9 do
    hl.bind(
        "SUPER + SHIFT + ".. tostring(i), 
        hl.dsp.window.move({ workspace = tostring(i) })
    )
end

---- Workspace Binds
hl.bind("SUPER + L", hl.dsp.focus({ workspace = "+1"}))
hl.bind("SUPER + H", hl.dsp.focus({ workspace = "-1"}))
for i = 1, 9 do
    hl.bind("SUPER + ".. tostring(i), hl.dsp.focus({ workspace = tostring(i) }))
end

---- Control
hl.bind(
    "XF86AudioRaiseVolume", 
    hl.dsp.exec_cmd("wpctl set-volume -l 1.5 @DEFAULT_AUDIO_SINK@ 5%+"),
    { repeating = true }
)

hl.bind(
    "XF86AudioLowerVolume", 
    hl.dsp.exec_cmd("wpctl set-volume -l 0 @DEFAULT_AUDIO_SINK@ 5%-"),
    { repeating = true }
)

hl.bind(
    "XF86AudioMute", 
    hl.dsp.exec_cmd("wpctl set-mute @DEFAULT_AUDIO_SINK@ toggle"),
    { repeating = true }
)

hl.bind(
    "XF86MonBrightnessUp", 
    hl.dsp.exec_cmd("brightnessctl set 5%+"),
    { repeating = true }
)

hl.bind(
    "XF86MonBrightnessDown", 
    hl.dsp.exec_cmd("brightnessctl set 5%-"),
    { repeating = true }
)

---- Misc
hl.bind("SUPER + SHIFT + R", hl.dsp.exec_cmd("hyprctl reload"))
hl.bind("SUPER + M", hl.dsp.exit())
hl.config({
    misc = {
        force_default_wallpaper = 2,
        disable_hyprland_logo = false,
        disable_splash_rendering = false,
    }
})
