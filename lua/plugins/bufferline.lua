return {
  {
  "akinsho/bufferline.nvim",
  version = "*",
  dependencies = {
    "nvim-tree/nvim-web-devicons",
  },
  config = function()
    require("bufferline").setup({
      options = {
        offsets = {
          {
            filetype = "snacks_layout_box",
            text = "",
            highlight = "Directory",
            separator = true,
            text_align = "left",
          },
        },
      },
    })
  end,
  },
}
