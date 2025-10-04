return { {
    'nvimdev/dashboard-nvim',
    event = 'VimEnter',
    dependencies = { { 'nvim-tree/nvim-web-devicons' } },
    opts = function()
        local opts = {
            theme = 'doom',
            config = {
                week_header = {
                    enable = true,
                },
                center = {
                    {
                        icon = '  ',
                        desc = 'Find File           ',
                        key = 'f',
                        action = 'Telescope find_files'
                    },
                    {
                        icon = '  ',
                        desc = 'Recent Files        ',
                        key = 'r',
                        action = 'Telescope oldfiles'
                    },
                    {
                        icon = '  ',
                        desc = 'Find Word           ',
                        key = 'g',
                        action = 'Telescope live_grep'
                    },
                    {
                        icon = '󰈔 ',
                        desc = 'New File            ',
                        key = 'n',
                        action =
                        'lua vim.ui.input({ prompt = "New file name: " }, function(fname) if fname ~= nil and fname ~= "" then vim.cmd("edit " .. fname) end end)'

                    },
                    {
                        icon = '  ',
                        desc = 'Bookmarks           ',
                        key = 'm',
                        action = 'Telescope marks'
                    },
                    {
                        icon = '  ',
                        desc = 'Load Last Session   ',
                        key = 's',
                        action = 'SessionLoad'
                    },
                    {
                        icon = '  ',
                        desc = 'Quit                ',
                        key = 'q',
                        action = 'qa'
                    },
                },
                footer = function()
                    local stats = require("lazy").stats()
                    local ms = (math.floor(stats.startuptime * 100 + 0.5) / 100)
                    return { "⚡ Neovim loaded " .. stats.loaded .. "/" .. stats.count .. " plugins in " .. ms .. "ms" }
                end
            },
        }
        -- open dashboard after closing lazy
        if vim.o.filetype == "lazy" then
            vim.api.nvim_create_autocmd("WinClosed", {
                pattern = tostring(vim.api.nvim_get_current_win()),
                once = true,
                callback = function()
                    vim.schedule(function()
                        vim.api.nvim_exec_autocmds("UIEnter", { group = "dashboard" })
                    end)
                end,
            })
        end
        return opts
    end
} }
