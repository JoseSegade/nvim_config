require("config.globals")
require("config.options")
require("config.lazy")

vim.defer_fn(function()
    require("config.keymaps")
end, 100)
require("themes.meerkat_light.init").colorscheme()

require("config.after")
