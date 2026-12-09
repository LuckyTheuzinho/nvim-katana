return {
  {
  "folke/snacks.nvim",
  priority = 1000,
  lazy = false,
  opts = {
    explorer = {
      enabled = true,
      replace_netrw = true,
      trash = true,
    },
    picker = {
      enabled = true,
     sources = {
       explorer = {
         hidden = true,
         ignored = true,
       layout = {
         preset = "sidebar",
         preview = false,
         layout = {
           width = 25,
           min_width = 25,
         }
       },
        },
      },
    },
  },
  },
}
