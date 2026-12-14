-- My keymaps --------------------

vim.keymap.set("n", "s", "<Nop>")

-- Lidando com os arquivos
vim.keymap.set("i", "fj", "<ESC>", { desc = "Sair do modo Insert para o Normal" })
vim.keymap.set("n", ";", "<S-:>", { desc = "A tecla ; ativa a Cmdline" })

--Salvar
vim.keymap.set("n", "ss", "<cmd>w<CR>", { desc = "Salvar" })
vim.keymap.set("n", "sd", "<cmd>wq<CR>", { desc = "Salvar e sair" })
vim.keymap.set("n", "sc", "<cmd>w<CR><cmd>ToggleTerm<CR>", { desc = "Salva e abre o ToggleTerm" })

--Sair
vim.keymap.set("n", "qq", "<cmd>q<CR>", { desc = "Sair" })
vim.keymap.set("n", "qn", "<cmd>q!<CR>", { desc = "Sair sem salvar" })

-- Navegação
vim.keymap.set("i", "<M-n>", "<Left>")
vim.keymap.set("i", "<M-m>", "<Down>")
vim.keymap.set("i", "<M-,>", "<Up>")
vim.keymap.set("i", "<M-.>", "<Right>")

-- Início e fim de linha
vim.keymap.set({ "n", "i" }, "<M-Space>", "<End>", { desc = "Fim da linha" })
vim.keymap.set({ "n", "i" }, "<C-M-Space>", "<Home>", { desc = "Início da linha" })

-- Copiar para a clipboard
vim.keymap.set("v", "c", '"+y')

-- Snacks(Eplorer) --------------
vim.keymap.set("n", "<M-e>", function()
  Snacks.explorer()
end, { desc = "Explorer" })

-- Telescope ----------------------

local builtin = require("telescope.builtin")

-- Encontrar arquivos
vim.keymap.set("n", "<leader>ff", builtin.find_files, {
  desc = "Find files",
})

-- Pesquisar texto nos arquivos
vim.keymap.set("n", "<leader>fg", builtin.live_grep, {
  desc = "Live grep",
})

-- Arquivos recentes
vim.keymap.set("n", "<leader>fr", builtin.oldfiles, {
  desc = "Recent files",
})

-- Buffers abertos
vim.keymap.set("n", "<leader>fb", builtin.buffers, {
  desc = "Find buffers",
})

-- Comandos disponíveis
vim.keymap.set("n", "<leader>fc", builtin.commands, {
  desc = "Find commands",
})

-- Ajuda do Neovim
vim.keymap.set("n", "<leader>fh", builtin.help_tags, {
  desc = "Help tags",
})

-- Buffers(Bufferline) -----------------------------
-- Próximo buffer
vim.keymap.set("n", "<Tab>", "<cmd>BufferLineCycleNext<CR>")

-- Buffer anterior
vim.keymap.set("n", "<S-Tab>", "<cmd>BufferLineCyclePrev<CR>")

-- Fechar buffer atual
vim.keymap.set("n", "<leader>d", "<cmd>bp | bd #<CR>", {
  desc = "Fecha o buffer",
})
vim.keymap.set("n", "<leader>bc", "<cmd>bd<CR>", {
  desc = "Fecha o buffer",
})

-- Whichkey
local wk = require("which-key")
wk.add({
  { "<leader>f", group = "Find" },
  { "s", group = "Save" },
  { "d", group = "Diagnostic" },
  { "q", group = "Quit" },
})

--Errors--------------
vim.keymap.set("n", "dd", vim.diagnostic.open_float, { desc = "Diagnóstico" })

vim.keymap.set("n", "dn", function()
  vim.diagnostic.jump({ count = 1, float = true })
end, { desc = "Proximo Diagnóstico" })
vim.keymap.set("n", "dp", function()
  vim.diagnostic.jump({ count = -1, float = true })
end, { desc = "Diagnóstico anterior" })

vim.keymap.set("n", "dl", function()
  vim.diagnostic.setqflist()
  vim.cmd("copen")
end, { desc = "Lista de Diagnósticos" })
