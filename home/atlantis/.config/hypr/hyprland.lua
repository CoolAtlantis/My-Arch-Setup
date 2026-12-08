hl.monitor({
    output   = "DP-3",
    mode     = "1920x1080@180",
    position = "0x0",
    scale    = "1.0",
    vrr      = 3,
})

local terminal    = "kitty"
local fileManager = "thunar"
local menu = "fuzzel"
local browser = "chromium --enable-features=VaapiOnNvidiaGPUs"

hl.on("hyprland.start", function()
    hl.exec_cmd("sleep 2 && waybar")
    hl.exec_cmd("sleep 1 && hyprpaper")
    hl.exec_cmd("sleep 3 && nm-applet --indicator")
    hl.exec_cmd("sleep 3 && blueman-applet")
    hl.exec_cmd("systemctl --user start hyprpolkitagent")
    hl.exec_cmd("/usr/sbin/openrgb --startminimized --profile 'main' & sleep 10 && pkill -x openrgb ")
    hl.exec_cmd("wl-clip-persist --clipboard regular")
end)

hl.env("XCURSOR_SIZE", "20")
hl.env("XCURSOR_THEME", "Bibata-Original-Classic")
hl.env("HYPRCURSOR_THEME", "Hypr-Bibata-Original-Classic")
hl.env("HYPRCURSOR_SIZE", "20")
hl.env("QT_QPA_PLATFORM", "wayland;xcb")
hl.env("QT_QPA_PLATFORMTHEME", "qt6ct")
hl.env("__GLX_VENDOR_LIBRARY_NAME", "nvidia")
hl.env("GSK_RENDERER", "gl")
hl.env("LIBVA_DRIVER_NAME", "nvidia")
hl.env("__GL_SHADER_DISK_CACHE_SIZE", "15000000000")

hl.config({
    general = {
        gaps_in = 2,
        gaps_out = 4,
        border_size = 2,
        col = {
            active_border = "rgba(595959bb)",
            inactive_border = "rgba(59595944)",
        },
        resize_on_border = false,
        allow_tearing = false,
        layout = "dwindle",

    },
    decoration = {
        rounding = 6,
        rounding_power = 4,
        shadow = {
            enabled = false,
            range = 4,
            render_power = 3,
            color = "rgba(1a1a1aee)",
        },
        blur = {
            enabled = true,
            size = 5,
            passes = 3,
            vibrancy = 0.1696,
            special = true,
            variant = "kawase",
        },
    },
    misc = {
        disable_hyprland_logo = true,
        disable_splash_rendering = true,
        render_unfocused_fps = 60,
    },
    input = {
        kb_layout  = "us,gr",
        kb_variant = "",
        kb_model   = "",
        kb_options = "altwin:swap_alt_win,lv3:ralt_alt",
        kb_rules   = "",
        sensitivity = 0,
        natural_scroll = true,
        accel_profile = "flat",
        force_no_accel = false,
    },
    debug = {
        full_cm_proto = true,
    },
    cursor = {
        no_hardware_cursors = 0,
        no_break_fs_vrr = 0,
    },
    render = {
        direct_scanout = 2,
        cm_auto_hdr = 0,
    },
    animations = {
        enabled = true,
    },
    quirks = {
        skip_non_kms_dmabuf_formats = true,
    },
})

hl.curve("easeOutQuint",    { type = "bezier", points = { {0.23, 1.00}, {0.32, 1.00} }})
hl.curve("easeInOutCubic",  { type = "bezier", points = { {0.65, 0.05}, {0.36, 1.00} }})
hl.curve("linear",          { type = "bezier", points = { {0.00, 0.00}, {1.00, 1.00} }})
hl.curve("almostLinear",    { type = "bezier", points = { {0.50, 0.50}, {0.75, 1.00} }})
hl.curve("quick",           { type = "bezier", points = { {0.15, 0.00}, {0.10, 1.00} }})
hl.curve("overshoot",       { type = "bezier", points = { {0.50, 0.90}, {0.10, 1.10} }})

hl.curve("easy",   { type = "spring", mass = 1, stiffness = 71.25, dampening = 15.82})
hl.curve("rubber", { type = "spring", mass = 1, stiffness = 70.00, dampening = 10.00})

hl.animation({ leaf = "global",        enabled = true,  speed = 1.00, bezier = "linear" })
hl.animation({ leaf = "windowsIn",     enabled = true,  speed = 4.00, bezier = "easeOutQuint", style = "popin 80%" })
hl.animation({ leaf = "windowsOut",    enabled = true,  speed = 3.00, bezier = "linear", style = "popin 80%" })
hl.animation({ leaf = "windowsMove",   enabled = true,  speed = 5.00, bezier = "easeOutQuint", })
hl.animation({ leaf = "fadeIn",        enabled = true,  speed = 1.73, bezier = "almostLinear", })
hl.animation({ leaf = "fadeOut",       enabled = true,  speed = 1.46, bezier = "almostLinear", })
hl.animation({ leaf = "fadeDim",       enabled = true,  speed = 2.00, bezier = "linear" })
hl.animation({ leaf = "layersIn",      enabled = true,  speed = 4.00, bezier = "easeOutQuint", style = "popin 80%" })
hl.animation({ leaf = "layersOut",     enabled = true,  speed = 1.50, bezier = "linear",       style = fade })
hl.animation({ leaf = "fadeLayersIn",  enabled = true,  speed = 1.80, bezier = "almostLinear" })
hl.animation({ leaf = "fadeLayersOut", enabled = true,  speed = 1.39, bezier = "almostLinear" })
hl.animation({ leaf = "workspacesIn",  enabled = true,  speed = 2.00, bezier = "linear", style = "fade" })
hl.animation({ leaf = "workspacesOut", enabled = true,  speed = 2.00, bezier = "linear", style = "fade" })
hl.animation({ leaf = "zoomFactor",    enabled = true,  speed = 7.00, bezier = "linear" })
hl.animation({ leaf = "specialWorkspace", enabled = true, speed = 1.00, bezier = "linear", style = "fade" })

hl.bind("SUPER + E",         hl.dsp.exec_cmd(fileManager))
hl.bind("SUPER + RETURN",    hl.dsp.exec_cmd(terminal))
hl.bind("SUPER + Q",         hl.dsp.window.close())
hl.bind("SUPER + SPACE",     hl.dsp.exec_cmd(menu))
hl.bind("SUPER + W",         hl.dsp.window.float ({action = "toggle"}))
hl.bind("SUPER + B",         hl.dsp.exec_cmd(browser))
hl.bind("SUPER + F1",        hl.dsp.exec_cmd("pavucontrol"))
hl.bind("SUPER + F2",        hl.dsp.exec_cmd("blueman-manager"))
hl.bind("SUPER + D",         hl.dsp.exec_cmd("chromium --enable-features=VaapiOnNvidiaGPUs https://discord.com/app"))
hl.bind("SUPER + F3",        hl.dsp.exec_cmd("missioncenter"))
hl.bind("SUPER + R",         hl.dsp.exec_cmd("hyprland-run"))
hl.bind("SUPER + SHIFT + S", hl.dsp.exec_cmd("hyprshot -m region --raw | satty --filename -"))
hl.bind("SUPER + S",         hl.dsp.exec_cmd("hyprshot -m output -m DP-3 -o /home/atlantis/Εικόνες --silent"))
hl.bind("SUPER + TAB",       hl.dsp.exec_cmd("hyprctl switchxkblayout current next"))
hl.bind("SUPER + G",         hl.dsp.exec_cmd("hyprpicker -an"))
hl.bind("SUPER + A",         hl.dsp.exec_cmd("killall -SIGUSR1 waybar"))
hl.bind("SUPER + F",         hl.dsp.window.fullscreen({mode = "maximized", action = "toggle"}))
hl.bind("SUPER + SHIFT + F", hl.dsp.window.fullscreen({mode = "fullscreen", action = "toggle"}))

hl.bind("SUPER + left",      hl.dsp.focus({ direction = "left" }))
hl.bind("SUPER + right",     hl.dsp.focus({ direction = "right" }))
hl.bind("SUPER + up",        hl.dsp.focus({ direction = "up" }))
hl.bind("SUPER + down",      hl.dsp.focus({ direction = "down" }))

hl.bind("SUPER + SHIFT + left", hl.dsp.window.move({ direction = "left" }))
hl.bind("SUPER + SHIFT + right", hl.dsp.window.move({ direction = "right" }))
hl.bind("SUPER + SHIFT + up", hl.dsp.window.move({ direction = "up" }))
hl.bind("SUPER + SHIFT + down", hl.dsp.window.move({ direction = "down" }))

hl.bind("SUPER + mouse:272", hl.dsp.window.drag(), { mouse = true })
hl.bind("SUPER + mouse:273", hl.dsp.window.resize(), { mouse = true })

hl.bind("SUPER + CONTROL + left",  hl.dsp.window.resize({ x = -40, y = 0, relative = true }), { repeating = true })
hl.bind("SUPER + CONTROL + right", hl.dsp.window.resize({ x = 40, y = 0, relative = true }),  { repeating = true })
hl.bind("SUPER + CONTROL + up",    hl.dsp.window.resize({ x = 0, y = -40, relative = true }), { repeating = true })
hl.bind("SUPER + CONTROL + down",  hl.dsp.window.resize({ x = 0, y = 40, relative = true }),  { repeating = true })

hl.bind("SUPER + 1",  hl.dsp.focus({ workspace = 1 }))
hl.bind("SUPER + 2",  hl.dsp.focus({ workspace = 2 }))
hl.bind("SUPER + 3",  hl.dsp.focus({ workspace = 3 }))
hl.bind("SUPER + 4",  hl.dsp.focus({ workspace = 4 }))
hl.bind("SUPER + 5",  hl.dsp.focus({ workspace = 5 }))
hl.bind("SUPER + 6",  hl.dsp.focus({ workspace = 6 }))
hl.bind("SUPER + 7",  hl.dsp.focus({ workspace = 7 }))
hl.bind("SUPER + 8",  hl.dsp.focus({ workspace = 8 }))
hl.bind("SUPER + 9",  hl.dsp.focus({ workspace = 9 }))
hl.bind("SUPER + 0",  hl.dsp.focus({ workspace = 10 }))

hl.bind("SUPER + SHIFT + 1", hl.dsp.window.move({ workspace = 1 }))
hl.bind("SUPER + SHIFT + 2", hl.dsp.window.move({ workspace = 2 }))
hl.bind("SUPER + SHIFT + 3", hl.dsp.window.move({ workspace = 3 }))
hl.bind("SUPER + SHIFT + 4", hl.dsp.window.move({ workspace = 4 }))
hl.bind("SUPER + SHIFT + 5", hl.dsp.window.move({ workspace = 5 }))
hl.bind("SUPER + SHIFT + 6", hl.dsp.window.move({ workspace = 6 }))
hl.bind("SUPER + SHIFT + 7", hl.dsp.window.move({ workspace = 7 }))
hl.bind("SUPER + SHIFT + 8", hl.dsp.window.move({ workspace = 8 }))
hl.bind("SUPER + SHIFT + 9", hl.dsp.window.move({ workspace = 9 }))
hl.bind("SUPER + SHIFT + 0", hl.dsp.window.move({ workspace = 10 }))

hl.bind("SUPER + mouse_down", hl.dsp.focus({ workspace = "e-1"}))
hl.bind("SUPER + mouse_up", hl.dsp.focus({workspace = "e+1"}))

hl.bind("SUPER + grave", hl.dsp.workspace.toggle_special("magic"))
hl.bind("SUPER + SHIFT + grave", hl.dsp.window.move({ workspace = "special:magic" }))

hl.bind("XF86AudioRaiseVolume", hl.dsp.exec_cmd("wpctl set-volume -l 1 @DEFAULT_AUDIO_SINK@ 5%+"))
hl.bind("XF86AudioLowerVolume", hl.dsp.exec_cmd("wpctl set-volume -l 1 @DEFAULT_AUDIO_SINK@ 5%-"))
hl.bind("XF86AudioMute",        hl.dsp.exec_cmd("wpctl set-mute @DEFAULT_AUDIO_SINK@ toggle"))
hl.bind("XF86AudioMicMute",     hl.dsp.exec_cmd("wpctl set-mute @DEFAULT_AUDIO_SOURCE@ toggle"))

hl.bind("XF86AudioNext",   hl.dsp.exec_cmd("playerctl next"))
hl.bind("XF86AudioPause",  hl.dsp.exec_cmd("playerctl play-pause"))
hl.bind("XF86AudioPlay",   hl.dsp.exec_cmd("playerctl play-pause"))
hl.bind("XF86AudioPrev",   hl.dsp.exec_cmd("playerctl previous"))

hl.bind("XF86PowerOff",    hl.dsp.exec_cmd("hyprshutdown --post-cmd 'shutdown now'"))

hl.window_rule({
    name  = "suppress-maximize-events",
    match = { class = ".*" },

    suppress_event = "maximize",
})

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

hl.layer_rule({
    name = "fuzzel",
    blur = true,
    match = { namespace = "launcher" },
    ignore_alpha = false,
})

hl.layer_rule({
    name = "waybar",
    blur = true,
    match = { namespace = "waybar" },
    ignore_alpha = false,
    xray = true,
})

hl.layer_rule ({
    name = "mako",
    blur = true,
    match = { namespace = "notifications" },
    ignore_alpha = false,
})

hl.window_rule({
    name = "proton games",
    match = {
        xdg_tag = "proton-game",
    },
    content = "game",
    sync_fullscreen = true,
    render_unfocused = true,
    idle_inhibit = always,
})

hl.window_rule({
    name = "32bit source games",
    match = {
        class = ".*_linux",
    },
    content = "game",
    sync_fullscreen = true,
    render_unfocused = true,
    idle_inhibit = always,
})

hl.window_rule({
    name = "64bit source games",
    match = {
        class = ".*_linux64",
    },
    content = "game",
    sync_fullscreen = true,
    render_unfocused = true,
    idle_inhibit = always,
})

hl.window_rule({
    name = "steam games",
    match = {
        class = "steam_app_.*",
    },
    content = "game",
    sync_fullscreen = true,
    render_unfocused = true,
    idle_inhibit = always,
})

hl.window_rule({
    name = "mpv",
    match = {
        class = "mpv",
    },
    content = "none",
    sync_fullscreen = true,
    render_unfocused = true,
    idle_inhibit = always,
})

hl.window_rule({
    name = "cs2",
    match = {
        class = "cs2",
    },
    content = "game",
    sync_fullscreen = true,
    render_unfocused = true,
    idle_inhibit = always,
})

hl.window_rule({
    name = "Minecraft",
    match = {
        class = "com.mojang.minecraft",
    },
    content = "game",
    sync_fullscreen = true,
    render_unfocused = true,
    idle_inhibit = always,
})

hl.window_rule({
    name = "davinci resolve",
    match = {
        class = "resolve",
    },
    no_blur = true,
    rounding = 0,
    no_follow_mouse = true,
})

hl.window_rule({
    name = "steam",
    match = {
        class = "steam",
    },
    no_blur = true,
})
