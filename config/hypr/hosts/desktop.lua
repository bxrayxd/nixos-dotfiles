-- Desktop PC (NVIDIA)

------------------
---- MONITORS ----
------------------

-- See https://wiki.hypr.land/Configuring/Basics/Monitors/
hl.monitor({
    output   = "DP-2",
    mode     = "2560x1440@165",
    position = "auto",
    scale    = "auto",
})
hl.monitor({
    output   = "HDMI-A-1",
    mode     = "3840x2160@60",
    position = "2560x0",
    scale    = 2,
    disabled = true,
})

-- NVIDIA: hardware cursors are glitchy
hl.config({
    cursor = {
        no_hardware_cursors = true,
    }
})
