hl.config({
    plugin = {
        scrolloverview = {
            layout = "vertical",
            scale = 0.5,
            gesture_distance = 300,
        },
    },
})

hl.bind("SUPER + O", function()
    hl.plugin.scrolloverview.overview("toggle all")
end)
