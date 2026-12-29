-- keymaps.lua
-- Defines my personal keybinds for standard neovim functions

vim.g.mapleader = ' '

-- buffers and navigation
vim.keymap.set('n', '<leader>bn', '<cmd>bnext<cr>', { desc = 'Next buffer' })
vim.keymap.set('n', '<leader>bp', '<cmd>bprev<cr>', { desc = 'Previous buffer' })
vim.keymap.set('n', '<leader>bd', '<cmd>bdelete<cr>', { desc = 'Delete buffer' })
vim.keymap.set('n', '<S-h>', '<cmd>bprev<cr>', { desc = 'Previous buffer' })
vim.keymap.set('n', '<S-l>', '<cmd>bnext<cr>', { desc = 'Next buffer' })
vim.keymap.set('n', '<leader>ls', '<cmd>ls<cr>', { desc = 'List buffers' })
vim.keymap.set('n', '<leader>e', '<cmd>Ex<cr>', { desc = 'File explorer' })

-- window / ctrl-w alternative
vim.keymap.set('n', '<leader>w', '<C-w>', { desc = 'Window commands' })

-- clear search highlight
vim.keymap.set('n', '<Esc>', '<cmd>nohlsearch<cr>', { desc = 'Clear search highlight' })
