return {
    "L3MON4D3/LuaSnip",
    lazy = false,
    dependencies = {
        "rafamadriz/friendly-snippets",
    },
    config = function()
        require("luasnip.loaders.from_vscode").lazy_load()
        require("luasnip.loaders.from_lua").load({
            paths = vim.fn.stdpath("config") .. "/lua/snippets",
        })
        require("luasnip").config.setup({})
    end
}
