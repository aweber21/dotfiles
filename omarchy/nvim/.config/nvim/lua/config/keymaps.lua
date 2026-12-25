-- Keymaps are automatically loaded on the VeryLazy event
-- Default keymaps that are always set: https://github.com/LazyVim/LazyVim/blob/main/lua/lazyvim/config/keymaps.lua
-- Add any additional keymaps here

-- <Esc> in Insert Mode
vim.keymap.set("i", "jj", "<Esc>", { desc = "Exit insert mode" })

-- Toggle Mouse (Disable by default)
Snacks.toggle.option("mouse", { off = "", on = "a", name = "Mouse" }):map("<Leader>um")
vim.o.mouse = ""
