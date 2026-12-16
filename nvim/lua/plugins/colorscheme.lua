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
          BlinkCmpMenu = { bg = "NONE", fg = colors.surface1 }, -- core block, "NONE" is transparent
          BlinkCmpMenuBorder = { bg = "NONE", fg = colors.mauve }, -- border frame
          BlinkCmpMenuSelection = { bg = colors.surface1, fg = colors.pink, bold = true }, -- line selected

          -- Documentation window (Ctrl + Space)
          BlinkCmpDoc = { bg = "NONE" },
          BlinkCmpDocBorder = { bg = "NONE", fg = colors.peach },
          BlinkCmpDocSeparator = { bg = colors.red, fg = colors.surface1 },

          -- Hover window (K)
          NoiceHover = { bg = "NONE", fg = colors.sapphire },
          NoiceHoverBorder = { bg = "NONE", fg = colors.sapphire },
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
