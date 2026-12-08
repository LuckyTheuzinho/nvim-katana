-- My keymaps --------------------

-- Lidando com os arquivos
vim.keymap.set("i", "zx", "<ESC>")
vim.keymap.set("n", ";", "<S-:>")
vim.keymap.set("n", "ss", ":w<CR>")
vim.keymap.set("n", "sd", ":wq<CR>")
vim.keymap.set("n", "q", ":q<CR>")
vim.keymap.set("n", "qw", ":q!<CR>")
-- Navegação
vim.keymap.set("i", "<M-n>", "<Left>")
vim.keymap.set("i", "<M-m>", "<Down>")
vim.keymap.set("i", "<M-,>", "<Up>")
vim.keymap.set("i", "<M-.>", "<Right>")
-- Início e fim de linha
vim.keymap.set("i", "<M-Space>", "<End>")
vim.keymap.set("n", "<M-Space>", "<End>")
vim.keymap.set("i", "<C-M-Space>", "<Home>")
vim.keymap.set("n", "<C-M-Space>", "<Home>")
-- Copiar da clipboard
vim.keymap.set("v", "c", '"+y')

-- Neo-tree --------------
vim.keymap.set("n", "<leader>e", "<cmd>Neotree toggle<cr>", {
    desc = "Abrir explorador de arquivos"
})

-- Telescope ----------------------

local builtin = require("telescope.builtin")

-- Encontrar arquivos
vim.keymap.set("n", "<leader>ff", builtin.find_files, {
    desc = "Find files"
})

-- Pesquisar texto nos arquivos
vim.keymap.set("n", "<leader>fg", builtin.live_grep, {
    desc = "Live grep"
})

-- Arquivos recentes
vim.keymap.set("n", "<leader>fr", builtin.oldfiles, {
    desc = "Recent files"
})

-- Buffers abertos
vim.keymap.set("n", "<leader>fb", builtin.buffers, {
    desc = "Find buffers"
})

-- Comandos disponíveis
vim.keymap.set("n", "<leader>fc", builtin.commands, {
    desc = "Find commands"
})

-- Ajuda do Neovim
vim.keymap.set("n", "<leader>fh", builtin.help_tags, {
    desc = "Help tags"
})

-- Buffers(Bufferline) -----------------------------

-- Próximo buffer
vim.keymap.set("n", "<Tab>", "<cmd>BufferLineCycleNext<CR>")
-- Buffer anterior
vim.keymap.set("n", "<S-Tab>", "<cmd>BufferLineCyclePrev<CR>")
-- Fechar buffer atual
vim.keymap.set("n", "<leader>w", "<cmd>bdelete<CR>")
-- Ir para buffer específico
vim.keymap.set("n", "<leader>1", "<cmd>BufferLineGoToBuffer 1<CR>")
vim.keymap.set("n", "<leader>2", "<cmd>BufferLineGoToBuffer 2<CR>")
vim.keymap.set("n", "<leader>3", "<cmd>BufferLineGoToBuffer 3<CR>")

-- Whichkey
local wk = require("which-key")
wk.add({
    { "<leader>f", group = "Find" },
    { "<leader>b", group = "Buffers" },
    { "<leader>e", group = "Explorer" },
    { "<leader>w", group = "Close buffer" },
    { "<leader>q", group = "Quit" },
})
