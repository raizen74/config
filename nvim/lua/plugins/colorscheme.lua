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
        transparent = true,
        solid = false,
      },
      integrations = {
        blink_cmp = true,
      },
      custom_highlights = function(colors)
        return {
          -- Autocomplete dropdown
          BlinkCmpMenu = { bg = colors.mantle },
          BlinkCmpMenuBorder = { fg = colors.blue, bg = colors.mantle },
          BlinkCmpMenuSelection = { bg = colors.surface1, style = { "bold" } },

          -- Documentation window (Ctrl + Space)
          BlinkCmpDoc = { bg = colors.mantle },
          BlinkCmpDocBorder = { fg = colors.blue, bg = colors.mantle },
          BlinkCmpDocSeparator = { fg = colors.surface1, bg = colors.mantle },
        }
      end,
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
