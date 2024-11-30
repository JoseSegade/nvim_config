return {
  "EdenEast/nightfox.nvim",
  lazy = false,
  priority = 999,
  config = function()
    local nightfox = require('nightfox')
    nightfox.setup({
      options = {
        transparent = true
      }
    })
    vim.cmd('colorscheme carbonfox')
  end
}
