vim.g.mapleader = " "
vim.g.maplocalleader = "\\"

-- leader
vim.keymap.set({ 'n', 'i', 'v', 'c', 't' }, '<C-n>', '<cmd>NvimTreeToggle<CR>', { desc = 'Toggle NvimTree' })
vim.keymap.set({ 'n', 'v', }, '<leader>tn', ':tabnext<CR>', { desc = 'Next Tab' })
vim.keymap.set({ 'n', 'v', }, '<leader>tp', ':tabprev<CR>', { desc = 'Previous Tab' })
vim.keymap.set({ 'n', 'v', }, '<leader>to', function()
    vim.cmd('tabnew')
    vim.cmd('Telescope find_files')
end, { desc = 'Open New Tab' })
vim.keymap.set('n', '<leader>q', '<cmd>qa<CR>', { desc = 'Quit' })

-- buffers
vim.keymap.set('n', '<Tab>', '<cmd>BufferLineCycleNext<CR>', { desc = 'Next Buffer (Tab-local)' })
vim.keymap.set('n', '<S-Tab>', '<cmd>BufferLineCyclePrev<CR>', { desc = 'Previous Buffer (Tab-local)' })
vim.keymap.set('n', '<C-w>', '<cmd>bd<CR>', { desc = 'Close Buffer' })

-- windows
vim.keymap.set('n', '<C-h>', '<C-w>h', { desc = 'Move to left window' })
vim.keymap.set('n', '<C-j>', '<C-w>j', { desc = 'Move to below window' })
vim.keymap.set('n', '<C-k>', '<C-w>k', { desc = 'Move to above window' })
vim.keymap.set('n', '<C-l>', '<C-w>l', { desc = 'Move to right window' })

vim.keymap.set('n', "<leader>ff", "<cmd>Telescope find_files<cr>", { desc = "Find File" })
