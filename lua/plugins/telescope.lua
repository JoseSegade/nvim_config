local keys = require("config.telescope_keymaps").keys

local config = function()
  local telescope = require("telescope")
  telescope.setup({
    defaults = {
      mappings = {
        i = {
          ["<C-j>"] = "move_selection_next",
          ["<C-k>"] = "move_selection_previous",
        },
      },
    },
    pickers = {
      find_files = {
        theme = "dropdown",
        previewer = false,
        hidden = true
      },
      live_grep = {
        theme = "dropdown",
        previewer = false
      },
      find_buffers = {
        theme = "dropdown",
        previewer = false
      }
    }
  })
end

return {
  "nvim-telescope/telescope.nvim",
  lazy = false,
  dependencies = { "nvim-lua/plenary.nvim" },
  config = config,
  keys = keys
}

