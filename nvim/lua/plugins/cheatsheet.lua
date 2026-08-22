return {
    "sudormrfbin/cheatsheet.nvim",
    requires = {
        {"nvim-telescope/telescope.nvim"},
        {"nvim-lua/popup.nvim"},
        {"nvim-lua/pleanry.nvim"},
    },
  config = function()
    local cheatsheet = require("cheatsheet")
    cheatsheet.setup({
        bundled_cheatsheets = {
            enabled = { "default" },
        },
    })
  end

}
