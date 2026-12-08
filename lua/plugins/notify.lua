
return {
    {
        "rcarriga/nvim-notify",
        config = function()
            local notify = require("notify")

            notify.setup({
                stages = "fade_in_slide_out",
                timeout = 5000,
                render = "compact",
                top_down = true,
                max_width = 50,
                max_height = 10,
            })

            vim.notify = notify
        end,
    },
}

