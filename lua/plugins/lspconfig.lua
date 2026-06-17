return {
    "neovim/nvim-lspconfig",
    event = { "BufReadPre", "BufNewFile" },
    dependencies = {
        {"j-hui/fidget.nvim", opts = {}} 
    },
    config = function()
        vim.lsp.config("pyright", {
            before_init = function(_, config)
                config.settings = config.settings or {}
                config.settings.python = { pythonPath = vim.fn.getcwd() .. "/.venv/bin/python" }
            end,
        })
        vim.lsp.enable({"pyright"})
    end,
}
