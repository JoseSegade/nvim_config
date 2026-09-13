return {
    {
        "mattn/emmet-vim",
        ft = {
            "html",
            "css",
            "scss",
            "javascriptreact",
            "typescriptreact",
            "astro",
            "vue",
            "svelte",
        },
        init = function()
            vim.g.user_emmet_leader_key = "<C-e>"
            vim.g.user_emmet_settings = {
                variables = { lang = "en" },
                html = { indent_blockelement = 1 },
            }
        end,
    },
    {
        "windwp/nvim-ts-autotag",
        event = { "BufReadPre", "BufNewFile" },
        opts = {},
    },
}
