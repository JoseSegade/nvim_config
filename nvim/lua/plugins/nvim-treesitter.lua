return {
    {
        "nvim-treesitter/nvim-treesitter",
        branch = 'master', 
        lazy = false,
        build = ":TSUpdate",
        ensure_installed = {
            "c",
            "lua",
            "vim",
            "markdown",
            "markdown_inline",
            "latex",
            "bibtex",
            "bash",
            "html",
            "css",
            "javascript",
            "typescript",
            "tsx",
            "astro",
            "vue",
        },
        highlight = {
            enable = true,
            additional_vim_regex_highlighting = false,
        }
    }
}
