return {
    "uga-rosa/ccc.nvim",
    event = "VeryLazy",
    config = function()
        local ccc = require("ccc")
        ccc.setup({
            highlighter = {
                auto_enable = true,
                lsp = true,
                filetypes = {
                    "css",
                    "scss",
                    "html",
                    "lua",
                    "javascript",
                    "typescript",
                    "astro",
                },
            },
            pickers = {
                ccc.picker.hex,
                ccc.picker.css_rgb,
                ccc.picker.css_hsl,
                ccc.picker.css_hwb,
            },
            inputs = {
                ccc.input.hsl,
                ccc.input.rgb,
            },
            outputs = {
                ccc.output.hex,
                ccc.output.css_rgb,
            },
        })
    end,
}
