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
          desc="Find [F]iles in project directory"
        },
        {
          "<leader>fg",
          function() require('fzf-lua').live_grep() end,
          desc="Find by [G]repping files in project directory"
        },
        {
          "<leader>fc",
          function() require('fzf-lua').files({cwd=vim.fn.stdpath("config")}) end,
          desc="Find files in neovim [C]onfiguration"
        },
        {
          "<leader>fw",
          function() require('fzf-lua').grep_cword() end,
          desc="Find current [W]ord"
        },
        {
          "<leader>fb",
          function() require('fzf-lua').buffers() end,
          desc="Find in open [B]uffers"
        },
        {
          "<leader>fk",
          function() require('fzf-lua').keymaps() end,
          desc="Find in [K]eymaps"
        },
        -- LSP stuff
        {
          "<leader>fr",
          function() require('fzf-lua').lsp_references() end,
          desc="Find [R]eferences"
        },
        {
          "<leader>fd",
          function() require('fzf-lua').lsp_declarations() end,
          desc="Find [D]eclarations"
        },
        {
          "<leader>fa",
          function() require('fzf-lua').lsp_finder() end,
          desc="Find [A]ll LSP locations, combined view"
        },
 


    },
    config = function(_, opts)
        local fzf = require("fzf-lua")
        fzf.setup(opts)
        fzf.register_ui_select()
    end,
}
