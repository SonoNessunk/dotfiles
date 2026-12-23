
--------------------------------
---- WINDOWS AND WORKSPACES ----
--------------------------------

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

hl.window_rule({
    name  = "move-hyprland-run",
    match = { class = "hyprland-run" },

    move  = "20 monitor_h-120",
    float = true,
})


-- SYSTEM --

hl.window_rule({
    name = "NetworkManager Connection Editor",
    match = { class = "nm-connection-editor" },
    float = true,
})

hl.window_rule({
    name = "Bluetooth TUI",
    match = {
        class = "floating-bluetui",
        title = "bluetui"
    },
    float = true,
})

hl.window_rule({
    name = "NetworkManager Rust GUI",
    match = {
        class = "nmrs",
        title = "nmrs"
    },
    float = true,
})


-- PEAZIP -- 

hl.window_rule({
    name = "Peazip",
    match = { class = "peazip" },
    float = true,
})

hl.window_rule({
    name = "Peazip Analyze",
    match = { class = "pea" },
    float = true,
})


-- FireFox --

hl.window_rule({
    name = "Picture-in-Picture",
    match = { title = "Picture-in-Picture" },
    float = true,
})

hl.window_rule({
    name = "Firefox Download Library",
    match = { title = "Library" },
    size = { 1000, 580 },
    float = true,
})


-- Thunar --

hl.window_rule({
    name = "Thunar Rename Dialog",
    match = { title = "^Rename.*" },
    float = true,
})

hl.window_rule({
    name = "Thunar Trash",
    match = { title = "^Trash.*" },
    float = true,
})

hl.window_rule({
    name = "Thunar File Operation Progress Dialog",
    match = { title = "File Operation Progress" },
    float = true,
})


-- STEAM --

hl.window_rule({
    name = "Steam Popups",
    match = {
        class = "^(steam)$",
        title = "negative:^([Ss]team)$",
    },
    float = true,
})


-- Random --

hl.window_rule({
    name = "XDG GTK Portal",
    match = { class = "xdg-desktop-portal-gtk" },
    float = true,
})

hl.window_rule({
    name = "KDE Calculator",
    match = { class = "org.kde.kalk" },
    float = true,
})


hl.workspace_rule({
    workspace = "2",
    persistent = true,
    monitor = "DP-1",
})

hl.workspace_rule({
    workspace = "1",
    persistent = true,
    monitor = "DVI-D-1",
})

