return {
  {
    "okuuva/auto-save.nvim",
    version = "^1.0.0", -- use latest 1.x release
    cmd = "ASToggle", -- allows toggling with :ASToggle
    event = { "InsertLeave", "TextChanged" }, -- loads automatically when you edit
    opts = {
      enabled = true,
      debounce_delay = 3000, -- 3000 ms = 3 seconds after last edit
      trigger_events = {
        immediate_save = { "BufLeave", "FocusLost", "QuitPre", "VimSuspend" },
        defer_save = { "InsertLeave", "TextChanged" },
        cancel_deferred_save = { "InsertEnter" },
      },
      -- Optional: set noautocmd = true if you don't want auto-save to trigger format-on-save
      noautocmd = false,
    },
  },
}
