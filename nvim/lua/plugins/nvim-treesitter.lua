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
        },
        highlight = {
            enable = true
        }
    }
}
