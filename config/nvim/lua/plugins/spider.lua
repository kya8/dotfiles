return {
    {
        "chrisgrieser/nvim-spider",
        lazy = true,

        opts = {
            subwordMovement = false
        },

        keys = function()
            local keys = {}
            for _, m in ipairs({ 'w', 'e', 'b', 'ge' }) do
                table.insert(keys, {
                    m,
                    ("<cmd>lua require('spider').motion(%q)<CR>"):format(m),
                    mode = { "n", "o", "x" }
                })

                table.insert(keys, {
                    '-' .. m,
                    ("<cmd>lua require('spider').motion(%q, {subwordMovement = true})<CR>"):format(m),
                    mode = { "n", "o", "x" }
                })
            end

            -- Restore default 'cw' behavior
            -- table.insert(keys, {
            --     "cw",
            --     "c<cmd>lua require('spider').motion('e')<CR>",
            --     mode = "n"
            -- })

            return keys
        end,
    }
}
