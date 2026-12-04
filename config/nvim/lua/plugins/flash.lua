return {
    {
        "folke/flash.nvim",
        event = "VeryLazy",
        ---@type Flash.Config
        opts = {},
        keys = {
            {
                "s",
                mode = { "n", "x", "o" },
                function() require("flash").jump() end,
                desc = "Flash jump"
            },
            {
                "gs",
                mode = { "n", "x", "o" },
                function() require("flash").jump({ jump = { pos = "end" } }) end,
                desc = "Flash jump (end)"
            },
            {
                "S",
                mode = { "n", "x", "o" },
                function() require("flash").treesitter() end,
                desc = "Flash Treesitter (range)"
            },
            {
                "r",
                mode = { "o" },
                function() require("flash").remote() end,
                desc = "Flash remote"
            },
            {
                "R",
                mode = { "o" },
                function() require("flash").treesitter_search() end,
                desc = "Flash Treesitter Search (range)"
            },
            {
                "<c-s>",
                mode = { "c" },
                function() require("flash").toggle() end,
                desc = "Toggle Flash Search"
            },
        },
    }
}
