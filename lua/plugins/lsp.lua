--jdtls por fora do Mason -----------
vim.lsp.config("jdtls", {
  cmd = { "jdtls" },
  filetypes = { "java" },
  capabilities = require("cmp_nvim_lsp").default_capabilities(),
  root_markers = {
    "gradlew",
    "mvnw",
    "pom.xml",
    "build.gradle",
    ".git",
  },
})
vim.lsp.enable("jdtls")

-- clangd -------------------------
vim.lsp.config("clangd", {
  cmd = { "clangd" },
  filetypes = { "c", "cpp", "objc", "objcpp" },
  capabilities = require("cmp_nvim_lsp").default_capabilities(),
})
vim.lsp.enable("clangd")

--LspAttach -----------------------
vim.api.nvim_create_autocmd("LspAttach", {
  callback = function(event)
  local opts = { buffer = event.buf }
    vim.keymap.set("n", "gd", vim.lsp.buf.definition, opts)
    vim.keymap.set("n", "gr", vim.lsp.buf.references, opts)
    vim.keymap.set("n", "K", vim.lsp.buf.hover, opts)
    vim.keymap.set("n", "<leader>rn", vim.lsp.buf.rename, opts)
    vim.keymap.set("n", "<leader>ca", vim.lsp.buf.code_action, opts)
  end,
})

--Import
return {
  {
  "neovim/nvim-lspconfig",
  },
  {
  "mason-org/mason.nvim",
    opts = {},
  },
  {
  "mason-org/mason-lspconfig.nvim",
  dependencies = {
    "mason-org/mason.nvim",
    "neovim/nvim-lspconfig",
  },
  opts = {
    ensure_installed = {
      "lua_ls",
      "clangd",
      --"bashls",
    },
  },
  config = function()
  vim.lsp.config("*", {
    capabilities = require("cmp_nvim_lsp").default_capabilities(),
  })
  end,
  },
}
