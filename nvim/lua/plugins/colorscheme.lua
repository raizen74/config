return {
  -- 1. Configure TokyoNight with transparency
  {
    "folke/tokyonight.nvim",
    opts = {
      transparent = true,
      styles = {
        sidebars = "transparent",
        floats = "transparent",
      },
    },
  },

  -- 2. Configure Catppuccin with transparency
  {
    "catppuccin/nvim",
    name = "catppuccin",
    opts = {
      transparent_background = true,
      float = {
        transparent = true, -- Makes floating windows transparent
        solid = false,
      },
    },
  },

  -- 3. Set your default active colorscheme
  {
    "LazyVim/LazyVim",
    opts = {
      -- Change this to "tokyonight" or "catppuccin"
      colorscheme = "catppuccin-mocha",
    },
  },
}
