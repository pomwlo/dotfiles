return {
    variant = "dark",

    base00 = "{{ colors.surface.dark.hex }}",
    base01 = "{{ colors.surface_container.dark.hex }}",
    base02 = "{{ colors.surface_variant.dark.hex }}",
    base03 = "{{ colors.outline.dark.hex }}",
    base04 = "{{ colors.on_surface_variant.dark.hex }}",
    base05 = "{{ colors.on_surface.dark.hex }}",
    base06 = "{{ colors.on_surface.dark.hex }}",
    base07 = "{{ colors.inverse_surface.dark.hex }}",

    base08 = "{{ colors.primary.dark.hex | to_color | set_hue: 0 | harmonize: {{ colors.primary.dark.hex | to_color }} | saturate: -20, "hsl" | set_lightness: 80 | format: "hex" }}",
    base09 = "{{ colors.primary.dark.hex | to_color | set_hue: 30 | harmonize: {{ colors.primary.dark.hex | to_color }} | saturate: -20, "hsl" | set_lightness: 80 | format: "hex" }}",
    base0A = "{{ colors.primary.dark.hex | to_color | set_hue: 60 | harmonize: {{ colors.primary.dark.hex | to_color }} | saturate: -20, "hsl" | set_lightness: 80 | format: "hex" }}",
    base0B = "{{ colors.primary.dark.hex | to_color | set_hue: 120 | harmonize: {{ colors.primary.dark.hex | to_color }} | saturate: -20, "hsl" | set_lightness: 80 | format: "hex" }}",
    base0C = "{{ colors.primary.dark.hex | to_color | set_hue: 180 | harmonize: {{ colors.primary.dark.hex | to_color }} | saturate: -20, "hsl" | set_lightness: 80 | format: "hex" }}",
    base0D = "{{ colors.primary.dark.hex | to_color | set_hue: 240 | harmonize: {{ colors.primary.dark.hex | to_color }} | saturate: -20, "hsl" | set_lightness: 80 | format: "hex" }}",
    base0E = "{{ colors.primary.dark.hex | to_color | set_hue: 300 | harmonize: {{ colors.primary.dark.hex | to_color }} | saturate: -20, "hsl" | set_lightness: 80 | format: "hex" }}",
    base0F = "{{ colors.primary.dark.hex | to_color | set_hue: 30 | harmonize: {{ colors.primary.dark.hex | to_color }} | saturate: -30, "hsl" | set_lightness: 68 | format: "hex" }}",
}
