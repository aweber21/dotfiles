--[[
Options
    - Configuration options for Neovim
--]]

-- Insert identifier at the bottom of the screen
vim.o.showmode = false

-- Folding
vim.opt.fillchars = { fold = ' ' }
vim.opt.foldenable = false
vim.opt.foldlevel = 99
vim.opt.foldmethod = 'indent'
