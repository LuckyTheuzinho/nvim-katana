return {
  {
  "folke/snacks.nvim",
  priority = 1000,
  lazy = false,
  opts = {
   --terminal = {},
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
         ignored = false,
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
