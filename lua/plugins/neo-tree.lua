return {
  {
    "nvim-neo-tree/neo-tree.nvim",
    branch = "v3.x",
    dependencies = {
      "nvim-lua/plenary.nvim",
      "nvim-tree/nvim-web-devicons",
      "MunifTanjim/nui.nvim",
    },
    cmd = "Neotree",
    config = function()
      require("neo-tree").setup({
		window = {
      position = "left",
      width = 25,
	    mappings = {
        ["h"] = "close_node",
        ["l"] = "open",
      },
    },
	   --------------
		filesystem = {
      filtered_items = {
      hide_dotfiles = false,
      },
    },
	  ---------------
    source_selector = {
    winbar = true,
    statusline = false,

    sources = {
      {
        source = "filesystem",
        display_name = "󰉓 File",
      },
      {
        source = "git_status",
        display_name = "󰊢 Git",
      },
      {
        source = "buffers",
        display_name = "󰈚 Buffs",
      },
    },
    content_layout = "center",
    tabs_layout = "equal",
    padding = 1,
    separator = " ",
    }
    -------------
    })
    end,

    init = function()
      if vim.fn.argc(-1) == 1 then
        local stat = vim.loop.fs_stat(vim.fn.argv(0))
        if stat and stat.type == "directory" then
          require("neo-tree").setup({
            filesystem = {
              hijack_netrw_behavior = "open_current",
            },
          })
        end
      end
    end,
  },
}
