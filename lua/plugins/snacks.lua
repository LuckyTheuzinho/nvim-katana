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
          ignored = false,
          layout = {
            preset = "sidebar",
            preview = false,
            layout = {
              width = 25,
              min_width = 25,
            },
            },
            actions = {
              -- Alt+w dentro do explorer volta para o buffer
            focus_editor = function(picker)
              local win = picker.main
              if win and vim.api.nvim_win_is_valid(win) then
                vim.api.nvim_set_current_win(win)
              else
                vim.cmd("wincmd p")
              end
              end,
            },
            win = {
              list = {
                keys = {
                  ["<A-w>"] = "focus_editor",
                  ["<A-s>"] = "focus_input", -- lista -> campo de pesquisa
                },
              },
              input = {
                keys = {
                  ["<A-w>"] = { "focus_editor", mode = { "n", "i" } },
                  ["<A-s>"] = { "focus_list", mode = { "n", "i" } }, -- pesquisa -> lista
                },
              },
            },
          },
        },
      },
    },
    keys = {
      -- Alt+w no buffer foca o explorer (abre se não estiver aberto)
      {
        "<A-w>",
        function()
          local explorer = Snacks.picker.get({ source = "explorer" })[1]
          if explorer then
            explorer:focus("list")
          else
            Snacks.explorer()
          end
        end,
        desc = "Focar no Explorer",
      },
    },
  },
}
