-- Laptop

------------------
---- MONITORS ----
------------------

-- Built-in panel at its preferred mode. Run `hyprctl monitors` on the
-- laptop and replace "eDP-1" / scale if needed.
hl.monitor({
    output   = "eDP-1",
    mode     = "preferred",
    position = "auto",
    scale    = "auto",
})

-- Any other monitor you plug in: preferred mode, placed automatically.
hl.monitor({
    output   = "",
    mode     = "preferred",
    position = "auto",
    scale    = "auto",
})

-- The panel is driven by nouveau (GT 650M); hardware cursors disappear on it
hl.config({
    cursor = {
        no_hardware_cursors = true,
    }
})
