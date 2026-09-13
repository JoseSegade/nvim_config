return {
    "windwp/nvim-autopairs",
    config = function()
        local autopairs = require("nvim-autopairs")
        autopairs.setup({
            check_ts = true,
            ts_config = {
                lua = { "string", "source" },
                javascript = { "string", "template_string" },
                astro = { "string", "template_string" },
                latex = false,
            }
        })
    end
}
