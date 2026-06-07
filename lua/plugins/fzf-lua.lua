return {
    "ibhagwan/fzf-lua",
    dependencies = { "nvim-mini/mini.icons" },
    opts = {
        keymap = {
            fzf = {
                ["tab"]   = "toggle",
                ["alt-a"] = "select-all",
                ["alt-d"] = "deselect-all",
            },
        },
    },
    keys = {
        {
          "<leader>ff",
          function() require('fzf-lua').files() end,
          desc="Find files in project directory"
        },
        {
          "<leader>fg",
          function() require('fzf-lua').live_grep() end,
          desc="Find files in project directory"
        },
        {
          "<leader>fc",
          function() require('fzf-lua').files({cwd=vim.fn.stdpath("config")}) end,
          desc="Find files in neovim configuration"
        },
        {
          "<leader>fw",
          function() require('fzf-lua').grep_cword() end,
          desc="Find current word"
        },
        {
          "<leader>fb",
          function() require('fzf-lua').buffers() end,
          desc="Find current word"
        },
    },
   -- config = function()
   --     local fzf = require("fzf-lua")
   --     fzf.setup({})
   --     fzf.register_ui_select()
   -- end,
}
