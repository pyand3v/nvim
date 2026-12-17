return {
    {
        -- Base16 engine used by the Noctalia-generated lua/matugen.lua (wallpaper palette).
        -- Loaded from lua/config/theme.lua; keep this spec so Noctalia's hook doesn't add another.
        "RRethy/base16-nvim",
        lazy = false,
        priority = 1000,
    },
    {
        "0xstepit/flow.nvim",
        lazy = false,
        priority = 1000,
        opts = {},
        config = function()
            require("flow").setup({
                transparent = true,
                fluo_color = "pink",
                mode = "normal",
                aggressive_spell = false,
            })
        end,
    },
    {
        "folke/tokyonight.nvim",
        lazy = false,
        priority = 1000,
        opts = { style = "storm" },
        config = function()
            require("tokyonight").setup({
                transparent = true,
            })
        end,
    },
    {
        "AlexvZyl/nordic.nvim",
        lazy = false,
        priority = 1000,
        config = function()
            require("nordic").setup({
                transparent_background = true,
                transparent = {
                    bg = false,
                    float = false,
                },
            })
        end,
    },
    {
        "rose-pine/neovim",
        name = "rose-pine",
        config = function()
            require("rose-pine").setup({
                dark_variant = "main",
                disable_background = true,
            })
        end,
    },
    {
        "catppuccin/nvim",
        name = "catppuccin",
        priority = 1000,
        config = function()
            require("catppuccin").setup({
                transparent_background = true,
            })
        end,
    },
    {
        "shaunsingh/nord.nvim",
        config = function()
            vim.g.nord_disable_background = true
            vim.g.nord_uniform_diff_background = false
        end,
    },
    {
        "Mofiqul/dracula.nvim",
        config = function()
            require("dracula").setup()
        end,
    },
    {
        "scottmckendry/cyberdream.nvim",
        lazy = false,
        priority = 1000,
        config = function()
            require("cyberdream").setup({
                transparent_background = true,
            })
        end,
    },
}
