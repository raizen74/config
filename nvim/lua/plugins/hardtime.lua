return {
  "m4xshen/hardtime.nvim",
  opts = {
    restriction_mode = "hint", -- show hints instead of blocking repeated keys
    hint = true, -- keep motion/command hints enabled
    notification = true, -- show notifications/messages
    disable_mouse = false, -- allow mouse actions
    disabled_keys = {
      ["<Up>"] = false,
      ["<Down>"] = false,
      ["<Left>"] = false,
      ["<Right>"] = false,
    },
  },
}
