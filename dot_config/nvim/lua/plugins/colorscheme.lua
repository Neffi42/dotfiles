local dark_theme = "onedark"
local light_theme = "onelight"

local function set_default_theme()
    local os_theme = os.getenv("OS_THEME") or "Dark"
    local new = (os_theme == "Light") and light_theme or dark_theme
    vim.cmd.colorscheme(new)
end

local function toggle_theme()
    local new = (vim.g.colors_name == dark_theme) and light_theme or dark_theme
    vim.cmd("colorscheme " .. new)
end

return {
    {
        "olimorris/onedarkpro.nvim",
        priority = 1000, -- Ensure it loads first
        config = function()
            set_default_theme()
            vim.keymap.set("n", "<leader>ut", function()
                vim.notify("Triggered: Toggle light/dark theme")
                toggle_theme()
            end, { desc = "Toggle light/dark theme" })
        end,
    },
}
