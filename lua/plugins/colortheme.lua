return {
  "folke/tokyonight.nvim",
  lazy = false,
  priority = 1000,
  opts = {
    transparent = true,
    styles = {
      sidebars = "transparent",
      floats = "transparent",
    },
  },
  config = function(_, opts)
    local tn = require("tokyonight")
    tn.setup(opts)
    
    vim.o.background = "dark"
    vim.cmd[[colorscheme tokyonight]]

    local is_transparent = true

    local function toggle_transparent()
      is_transparent = not is_transparent
      tn.setup({
        transparent = is_transparent,
        styles = {
          sidebars = is_transparent and "transparent" or "dark",
          floats = is_transparent and "transparent" or "dark",
        },
      })
      vim.cmd[[colorscheme tokyonight]]
  end
      
    vim.keymap.set('n', '<leader>bt', toggle_transparent, { noremap = true, silent = true })
  end
}
