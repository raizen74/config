return {
  "folke/noice.nvim",
  optional = true,
  opts = {
    views = {
      hover = {
        -- Adds a rounded frame to the Hover (K) window
        border = {
          style = "rounded",
        },
        win_options = {
          winhighlight = {
            Normal = "NoiceHover",
            FloatBorder = "NoiceHoverBorder",
          },
        },
      },
    },
  },
}
