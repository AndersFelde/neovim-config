local function on_attach(bufnr)
    local api = require "nvim-tree.api"

    local function opts(desc)
        return { desc = "nvim-tree: " .. desc, buffer = bufnr, noremap = true, silent = true, nowait = true }
    end

    -- default mappings
    api.config.mappings.default_on_attach(bufnr)

    -- custom mappings
    vim.keymap.set("n", "l", api.node.open.edit, opts("Up"))
    vim.keymap.set("n", "?", api.tree.toggle_help, opts("Help"))
    vim.keymap.set("n", "v", api.node.open.vertical, opts("Open: Vertical Split"))
    vim.keymap.set("n", "h", api.node.open.horizontal, opts("Open: Horizontal Split"))
end

return {
    { "tiagovla/scope.nvim", opts = true, config = true }
    ,
    {
        "nvim-tree/nvim-tree.lua",
        version = "*",
        lazy = false,
        dependencies = {
            "nvim-tree/nvim-web-devicons",
        },
        opts = { on_attach = on_attach }
    },
    {
        'akinsho/bufferline.nvim',
        dependencies = 'nvim-tree/nvim-web-devicons',
        opts = {
            options = {
                indicator = {
                    icon = '▎', -- this should be omitted if indicator style is not 'icon'
                    style = 'icon'
                },
            },
        },
    },
    {
        'nvim-lualine/lualine.nvim',
        opts = {
            options = {
                globalstatus= true
            }
        },
        dependencies = { 'nvim-tree/nvim-web-devicons' },
        extensions = { "nvim-tree" }
    }

}
