-- Ctrl + j - move pra baixo no find file e find grep
-- Ctrl + k - move pra cima no find file e find grep
return {
    {
        "nvim-telescope/telescope.nvim",
        --tag = "0.1.8",
        branch = "master",
        dependencies = {
            "nvim-lua/plenary.nvim",
            "nvim-tree/nvim-web-devicons",
        },
        config = function()
            require("telescope").setup({
            defaults = {
              mappings = {
                i = {
                  ["<C-j>"] = "move_selection_next",
                  ["<C-k>"] = "move_selection_previous",
                },
                n = {
                  ["j"] = "move_selection_next",
                  ["k"] = "move_selection_previous",
                },
              },
            },
            })
        end,
    },
}
