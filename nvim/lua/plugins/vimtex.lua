-- In Cachy os I've installed texlive-binextra texlive-latex
-- texlive-latextra texlive-fontsrecommended

return {
    "lervag/vimtex",
    lazy = false,
    init = function()
        -- Compiler
        vim.g.vimtex_compiler_method = "latexmk"

        vim.g.vimtex_compiler_latexmk = {
            options = {
                "-pdf",
                --"-pdflua",
                --"-pdfxe",
                "-verbose",
                "-file-line-error",
                "-synctex=1",
                "-interaction=nonstopmode",
            }
        }

        -- Open file
        vim.g.vimtex_view_method = "mupdf"
        vim.g.vimtex_view_mupdf_sync = 1
        vim.g.vimtex_view_mupdf_sync_method = "synctex"

        -- Errors
        vim.g.vimtex_quickfix_mode = 1
        vim.g.vimtex_quickfix_autojump = "never"

        -- Collapse sections
        vim.g.vimtex_fold_enabled = 1
        vim.g.vimtex_fold_manual = 0

    end
}
