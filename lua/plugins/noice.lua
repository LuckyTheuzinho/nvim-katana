return {
  {
    "folke/noice.nvim",
    opts = {
      cmdline = {
        format = {
          cmdline = {
            view = "cmdline_popup",
          },
          input = {
            view = "cmdline_popup",
          },
        },
      },
      views = {
        cmdline_popup = {
          win_options = {
            winhighlight = "Normal:Normal,Normal:Normal",
            --winhighlight = "Normal:Normal,FloatBorder:FloatBorder",
          },
        },
      },
    },
  },
}

