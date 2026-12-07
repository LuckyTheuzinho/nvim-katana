-- My keymaps

vim.keymap.set("i", "zx", "<ESC>")
vim.keymap.set("n", ";", "<S-:>")
vim.keymap.set("n", "ss", ":w<CR>")
vim.keymap.set("n", "sd", ":wq<CR>")
vim.keymap.set("n", "q", ":q<CR>")
vim.keymap.set("n", "qw", ":q!<CR>")

vim.keymap.set("i", "<M-n>", "<Left>")
vim.keymap.set("i", "<M-m>", "<Down>")
vim.keymap.set("i", "<M-,>", "<Up>")
vim.keymap.set("i", "<M-.>", "<Right>")

vim.keymap.set("i", "<M-Space>", "<End>")
vim.keymap.set("i", "<C-M-Space>", "<Home>")

vim.keymap.set("v", "c", '"+y')

-- Neo-tree
vim.keymap.set("n", "<leader>e", "<cmd>Neotree toggle<cr>", {
    desc = "Abrir explorador de arquivos"
})
