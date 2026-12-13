hl.window_rule({
    name = "suppress-maximize-events",
    match = { class = ".*" },

    suppress_event = "maximize",
})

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

    no_focus = true,
})

hl.layer_rule({
    name = "waybar-blur",
    match = { namespace = "^waybar$" },
    blur = true,
    animation = "slide top",
})

hl.layer_rule({
    name = "fuzzel-blur",
    match = { namespace = "^fuzzel$" },
    blur = true,
    animation = "popin 50%",
})

hl.layer_rule({
    name = "dunst-blur",
    match = { namespace = "^notifications$" },
    blur = true,
    animation = "slide right",
})

hl.window_rule({
    name = "float-satty",
    match = { class = "com.gabm.satty" },

    float = true,
    center = true,
    size = { "monitor_w*0.6", "monitor_h*0.6" },
})
