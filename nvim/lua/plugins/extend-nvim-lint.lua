return {
  {
    "mfussenegger/nvim-lint",
    opts = function(_, opts)
      opts.linters_by_ft = opts.linters_by_ft or {}
      opts.linters_by_ft.python = { "mypy" }
      opts.linters = opts.linters or {}
      opts.linters.mypy = vim.tbl_deep_extend("force", opts.linters.mypy or {}, {
        cmd = "uv",
        args = {
          "run",
          "--project",
          function()
            return vim.fs.root(0, { "uv.lock", "pyproject.toml" }) or vim.fn.getcwd()
          end,
          "mypy",
          "--show-column-numbers",
          "--show-error-end",
          "--hide-error-context",
          "--no-color-output",
          "--no-error-summary",
          "--no-pretty",
        },
        stdin = false,
      })
    end,
  },
}
