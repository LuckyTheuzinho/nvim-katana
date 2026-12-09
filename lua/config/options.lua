-- Tabs ---------------------------
vim.opt.tabstop = 2
vim.opt.shiftwidth = 2
vim.opt.softtabstop = 2
vim.opt.expandtab = true

-- Line Numbers -------------------
vim.opt.number = true
vim.opt.relativenumber = true

--Cursor
vim.opt.cursorline = true

-- Tree sitter --------------------
vim.api.nvim_create_autocmd("FileType", {
    pattern = {
        "java",
        "c",
        "bash",
        "lua",
        "vim",
        "json",
        "markdown",
    },
    callback = function()
        vim.treesitter.start()
    end,
})
