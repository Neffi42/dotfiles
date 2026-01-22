local function ensure_copilot_and_run(cmd, notify_msg)
    if not vim.g.copilot_enabled then
        ToggleCopilot()
    end

    vim.cmd(cmd)

    if notify_msg then
        vim.notify(notify_msg)
    end
end

return {
    "olimorris/codecompanion.nvim",
    dependencies = {
        "nvim-lua/plenary.nvim",
        "nvim-treesitter/nvim-treesitter",
    },
    opts = {
        opts = {
            log_level = "TRACE",
        },
    },
    keys = {
        {
            "<leader>aa",
            function()
                ensure_copilot_and_run("CodeCompanionActions", "Triggered: CodeCompanion Actions")
            end,
            mode = { "n", "v" },
            desc = "CodeCompanion Actions",
        },
        {
            "<leader>ac",
            function()
                ensure_copilot_and_run("CodeCompanionChat Toggle", "Triggered: Toggle CodeCompanion Chat")
            end,
            mode = { "n", "v" },
            desc = "Toggle CodeCompanion Chat",
        },
        {
            "ay",
            function()
                ensure_copilot_and_run("CodeCompanionChat Add", "Triggered: Add to CodeCompanion Chat")
            end,
            mode = "v",
            desc = "Add to CodeCompanion Chat",
        },
        {
            "<leader>at",
            function()
                ToggleCopilot()
            end,
            mode = { "n", "v" },
            desc = "Toggled Copilot",
        },
    },
}
