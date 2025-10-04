local keys = {
    {
        "<leader>?",
        function()
            require("which-key").show({ global = false })
        end,
        desc = "Local Keymaps",
    },
}
return { {
    {
        "folke/which-key.nvim",
        event = "VeryLazy",
        opts = {
            spec = {
                { "<leader>f",  group = "file" }, -- group
                { "<leader>t",  group = "tab" }, -- group
            }
            -- your configuration comes here
            -- or leave it empty to use the default settings
            -- refer to the configuration section below
        },
        keys = keys,
        dependencies = 'nvim-tree/nvim-web-devicons',
    }
} }
