local theme = require("custom.matugen")

cafe.plugin("tinted-theming/tinted-nvim", function(tinted)
    tinted.setup({
        default_scheme = "base16-dots",
        ui = {
            transparent = true,
        },
        schemes = {
            ["base16-dots"] = theme,
        },
    })
end)

local function apply_statusline_colors()
    local palette = require("tinted-nvim").get_palette()
    if not palette then
        return
    end

    local set = vim.api.nvim_set_hl

    set(0, "StatusLine", { fg = palette.base05, bg = "NONE" })
    set(0, "StatusLineNC", { fg = palette.base04, bg = "NONE" })
    set(0, "SLAlt", { fg = palette.base05, bg = palette.base01 })
    set(0, "WinBar", { fg = palette.base05, bg = palette.base01 })
    set(0, "WinBarNC", { fg = palette.base05, bg = palette.base01 })
    set(0, "SLDiagErr", { fg = palette.base08, bg = palette.base01 })

    local modes = {
        N = palette.base0D,
        I = palette.base0B,
        V = palette.base0A,
        S = palette.base0A,
        R = palette.base08,
        C = palette.base0E,
        T = palette.base0C,
    }

    for tag, bg in pairs(modes) do
        local spec = { fg = palette.base00, bg = bg, bold = true }
        set(0, "SLMode" .. tag, spec)
        set(0, "SLLocIcon" .. tag, spec)
        set(0, "SLLoc" .. tag, spec)
    end

    set(0, "SLFile", { fg = palette.base05, bg = palette.base02 })
    set(0, "SLFileIcon", { fg = palette.base0D, bg = palette.base02 })
    set(0, "SLMod", { fg = palette.base0A, bg = palette.base02 })
    set(0, "SLLspIcon", { fg = palette.base0C, bg = palette.base02 })
    set(0, "SLLsp", { fg = palette.base05, bg = palette.base02 })
end

vim.api.nvim_create_autocmd("ColorScheme", {
    group = vim.api.nvim_create_augroup("CafeStatuslineColors", { clear = true }),
    callback = apply_statusline_colors,
})

apply_statusline_colors()

cafe.bind("<leader>e", function()
    require("nvim-tree.api").tree.toggle()
end, "Toggle NvimTree")
