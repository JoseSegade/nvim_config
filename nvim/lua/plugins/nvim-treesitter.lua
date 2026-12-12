return {
    "nvim-treesitter/nvim-treesitter",
    branch = 'main',
    lazy = false,
    build = ":TSUpdate",
    config = function()
        local ensure_installed = {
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
        }
        require("nvim-treesitter").install(ensure_installed)
    end,
}
