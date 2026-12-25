return {
    "rose-pine/neovim",
    name = "rose-pine",
    lazy = false,
    priority = 1000,

    opts = {
        variant = "main", -- main, moon, dawn

        styles = {
            bold = true,
            italic = true,
            transparency = true,
        },

        highlight_groups = {
            -- Line numbers
            LineNr = { fg = "subtle" },
            LineNrAbove = { fg = "subtle" },
            LineNrBelow = { fg = "subtle" },
            CursorLineNr = { fg = "text", bold = true },

            -- Force transparency in common groups
            Normal = { bg = "NONE" },
            NormalNC = { bg = "NONE" },
            NormalFloat = { bg = "NONE" },
            FloatBorder = { bg = "NONE" },
            SignColumn = { bg = "NONE" },
            EndOfBuffer = { bg = "NONE" },

            -- Neo-tree
            NeoTreeNormal = { bg = "NONE" },
            NeoTreeNormalNC = { bg = "NONE" },
            NeoTreeEndOfBuffer = { bg = "NONE" },
        },
    },

    config = function(_, opts)
        require("rose-pine").setup(opts)
        vim.cmd.colorscheme("rose-pine")
    end,
}
