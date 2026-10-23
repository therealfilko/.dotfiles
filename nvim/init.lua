require("therealfilko")
require("therealfilko.lazy")

local solarized_osaka = "solarized-osaka"
local solarized_osaka_light = "solarized-osaka-light"

local gruvbox = "gruvbox-material"

local function set_colorscheme(color)
    vim.cmd.colorscheme(color)

    -- Transparenz beibehalten
    vim.api.nvim_set_hl(0, "Normal", { bg = "none" })
    vim.api.nvim_set_hl(0, "NormalFloat", { bg = "none" })
end

require("auto-dark-mode").setup({
    set_dark_mode = function()
        vim.o.background = "dark"
        set_colorscheme(gruvbox)
    end,

    set_light_mode = function()
        vim.o.background = "light"
        set_colorscheme(gruvbox)
    end,

    update_interval = 3000,
})
