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

--Corrigindo o erro de não substituir o primeiro buffer(abrir com nvim ./)
-- Remove o buffer vazio inicial após abrir um arquivo
local startup_buf = vim.api.nvim_get_current_buf()

vim.api.nvim_create_autocmd("BufEnter", {
  callback = function()
    if not vim.api.nvim_buf_is_valid(startup_buf) then
      return
    end

    local current = vim.api.nvim_get_current_buf()

    -- Só age quando um arquivo real é aberto
    if vim.api.nvim_buf_get_name(current) == "" then
      return
    end

    -- Verifica se o buffer inicial ainda está vazio
    if
      vim.api.nvim_buf_get_name(startup_buf) == ""
      and vim.bo[startup_buf].buftype == ""
      and not vim.bo[startup_buf].modified
      and #vim.fn.win_findbuf(startup_buf) == 0
    then
      local lines = vim.api.nvim_buf_get_lines(startup_buf, 0, -1, false)

      if #lines == 1 and lines[1] == "" then
        vim.api.nvim_buf_delete(startup_buf, { force = false })
      end
    end
  end,
})
