return {
  "nvim-lualine/lualine.nvim",
  opts = function(_, opts)
    -- 1. Keep custom separators in opts.options
    opts.options = opts.options or {}
    opts.options.section_separators = { left = "", right = "" }
    opts.options.component_separators = { left = "", right = "" }

    -- 2. Show only the filename in opts.sections.lualine_c
    opts.sections = opts.sections or {}
    opts.sections.lualine_c = opts.sections.lualine_c or {}
    opts.sections.lualine_c[4] = {
      "filename",
      path = 0,
      symbols = {
        modified = " ●",
        readonly = " 󰌾",
        unnamed = "[No Name]",
      },
    }
  end,
}
