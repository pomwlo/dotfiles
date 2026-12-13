hl.config({
    general = {
        gaps_in = 2,
        gaps_out = 8,

        border_size = 2,

        col = {
            active_border = active_border,
            inactive_border = "rgba(00000000)",
        },

        resize_on_border = false,
        allow_tearing = false,
        layout = "dwindle",

    },

    scrolling = {
        fullscreen_on_one_column = false,
        column_width = 0.98,
        focus_fit_method = 0,
    },

    decoration = {
        rounding = 0,
        rounding_power = 1,

        active_opacity = 1.0,
        inactive_opacity = 1.0,

        shadow = {
            enabled = false,
            range = 12,
            render_power = 2,
            offset = { 0, 0 },
            color = "rgba(00000052)",
        },

        blur = {
            enabled = true,
            size = 10,
            passes = 2,
            brightness = 0.765,
        },
    },

    animations = { enabled = true },
})

hl.curve("popIn", {
    type = "bezier",
    points = {
        { 0.34, 1.16 },
        { 0.64, 1 },
    },
})

hl.curve("softOut", {
    type = "bezier",
    points = {
        { 0.55, 0.055 },
        { 0.675, 0.19 },
    },
})

hl.curve("smoothInOut", {
    type = "bezier",
    points = {
        { 0.68, -0.035 },
        { 0.32, 1.035 },
    },
})

hl.animation({
    leaf = "global",
    enabled = true,
    speed = 10,
    bezier = "smoothInOut",
})

hl.animation({
    leaf = "border",
    enabled = false,
})

hl.animation({
    leaf = "windows",
    enabled = true,
    speed = 1.9,
    bezier = "smoothInOut",
})

hl.animation({
    leaf = "windowsIn",
    enabled = true,
    speed = 2.1,
    bezier = "popIn",
    style = "popin 50%",
})

hl.animation({
    leaf = "windowsOut",
    enabled = true,
    speed = 1.5,
    bezier = "softOut",
    style = "popin 50%",
})

hl.animation({
    leaf = "fadeIn",
    enabled = true,
    speed = 1.9,
    bezier = "popIn",
})

hl.animation({
    leaf = "fadeOut",
    enabled = true,
    speed = 1.3,
    bezier = "softOut",
})

hl.animation({
    leaf = "fade",
    enabled = true,
    speed = 1.9,
    bezier = "smoothInOut",
})

hl.animation({
    leaf = "layers",
    enabled = true,
    speed = 2.1,
    bezier = "smoothInOut",
})

hl.animation({
    leaf = "layersIn",
    enabled = true,
    speed = 2.1,
    bezier = "smoothInOut",
    style = "slide right",
})

hl.animation({
    leaf = "layersOut",
    enabled = true,
    speed = 1.5,
    bezier = "smoothInOut",
    style = "slide right",
})

hl.animation({
    leaf = "fadeLayersIn",
    enabled = true,
    speed = 1.7,
    bezier = "popIn",
})

hl.animation({
    leaf = "fadeLayersOut",
    enabled = true,
    speed = 1.3,
    bezier = "softOut",
})

hl.animation({
    leaf = "workspaces",
    enabled = true,
    speed = 2.1,
    bezier = "smoothInOut",
    style = "slide",
})

hl.animation({
    leaf = "workspacesIn",
    enabled = true,
    speed = 2.1,
    bezier = "popIn",
    style = "slide",
})

hl.animation({
    leaf = "workspacesOut",
    enabled = true,
    speed = 1.5,
    bezier = "softOut",
    style = "slide",
})

hl.animation({
    leaf = "zoomFactor",
    enabled = true,
    speed = 2.8,
    bezier = "popIn",
})

hl.config({
    dwindle = { preserve_split = true },
})
