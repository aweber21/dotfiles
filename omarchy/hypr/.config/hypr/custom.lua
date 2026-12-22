hl.config({
    input = {
        -- Change speed of keyboard repeat.
        repeat_rate = 40,
        repeat_delay = 250,

        -- Increase sensitivity for mouse/trackpad (default: 0).
        sensitivity = 1.00,

        -- Turn off mouse acceleration (default: adaptive).
        accel_profile = "flat",

        touchpad = {
            -- Use natural (inverse) scrolling.
            natural_scroll = true,

            -- Use two-finger clicks for right-click instead of lower-right corner.
            clickfinger_behavior = true,

            -- Control the speed of your scrolling.
            scroll_factor = 0.001,

            -- Enable the touchpad while typing.
            disable_while_typing = false,

            -- Make taps only click: a tap followed by a touch-and-move no longer
            -- starts a drag or a text selection.
            tap_and_drag = true,
        },
    },
})
