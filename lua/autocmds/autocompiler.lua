vim.api.nvim_create_autocmd("BufWritePost", {
    callback = function()
      print("Arquivos salvo!")
    end,
})

-- Compila um arquivo C assim que o buffer é salvo.
vim.api.nvim_create_autocmd("BufWritePost", {
  pattern = "*.c",
  callback = function()
    local file = vim.fn.expand("%")
    local output = vim.fn.expand("%:r")

    vim.system({ "gcc", file, "-o", output }, { text = true }, function(result)
      vim.schedule(function()
        if result.code == 0 then
          vim.notify("Compilado com sucesso!", vim.log.levels.INFO)
        else
          vim.notify(result.stderr, vim.log.levels.ERROR)
        end
      end)
    end)
  end,
})

