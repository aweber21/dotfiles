-- Neovim custom config (converted from arch/.config/vim/vimrc)
-- Loaded from init.lua via the dotstow-managed include block.

-- Buffers / command line
vim.opt.hidden = true
vim.opt.wildmenu = true
vim.opt.incsearch = true

-- Jump between matching pairs (e.g. if/else) with '%'
vim.cmd.runtime("macros/matchit.vim")

-- Reload files changed outside of Neovim
vim.opt.autoread = true

-- Display
vim.opt.scrolloff = 5
vim.opt.showcmd = true

-- Line numbers / cursor
vim.opt.ruler = true
vim.opt.number = true
vim.opt.cursorline = true
vim.opt.cursorlineopt = "number"
vim.api.nvim_set_hl(0, "CursorLineNr", { fg = "Magenta", bold = true })

-- Indentation
vim.opt.tabstop = 4
vim.opt.shiftwidth = 4
vim.opt.expandtab = true
vim.opt.smarttab = true
vim.opt.autoindent = true

-- Text wrapping
vim.opt.textwidth = 80

-- Intuitive backspace behavior
vim.opt.backspace = { "indent", "eol", "start" }

-- Filetype detection / plugins / indentation and syntax highlighting
-- (Neovim enables these by default; kept explicit for parity)
vim.cmd.filetype("plugin indent on")
vim.cmd.syntax("on")

-- Restore cursor position when reopening a file
vim.api.nvim_create_autocmd("BufReadPost", {
    callback = function(args)
        local mark = vim.api.nvim_buf_get_mark(args.buf, '"')
        local line = mark[1]
        local last = vim.api.nvim_buf_line_count(args.buf)
        local ft = vim.bo[args.buf].filetype

        if line > 0
            and line <= last
            and not ft:match("commit")
            and not vim.tbl_contains({ "xxd", "gitrebase", "tutor" }, ft)
            and not vim.wo.diff
        then
            pcall(vim.api.nvim_win_set_cursor, 0, mark)
        end
    end,
})

-- Keybinds
vim.keymap.set("i", "jj", "<Esc>", { noremap = true })
