function ToggleCopilot()
    if pcall(require, "copilot") then
        local toggle = not vim.g.copilot_enabled
        vim.g.copilot_enabled = toggle

        local copilot_cmd = require("copilot.command")
        if toggle then
            copilot_cmd.enable()
        else
            copilot_cmd.disable()
        end

        vim.notify("Toggled Copilot")
    end
end

return {
    "zbirenbaum/copilot.lua",
    config = function()
        vim.g.copilot_enabled = false
        require("copilot.command").disable()
    end,
}
