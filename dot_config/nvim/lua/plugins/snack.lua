return {
    "folke/snacks.nvim",
    opts = {
        dashboard = {},
        explorer = {
            auto_close = true,
            hidden = true,
        },
        picker = {
            sources = {
                explorer = {
                    hidden = true,
                    ignored = true,
                },
            },
        },
    },
}
