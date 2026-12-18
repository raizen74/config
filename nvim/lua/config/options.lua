-- Options are automatically loaded before lazy.nvim startup
-- Default options that are always set: https://github.com/LazyVim/LazyVim/blob/main/lua/lazyvim/config/options.lua
-- Add any additional options here
-- Omakub Editor Behaviors
vim.opt.relativenumber = true -- Enables hybrid relative line numbers
vim.opt.scrolloff = 8 -- Keeps 8 lines visible above/below the cursor
vim.opt.sidescrolloff = 8 -- Keeps 8 columns visible left/right
vim.opt.wrap = false -- Disables word wrapping by default
vim.opt.timeoutlen = 150 -- Reduces the wait for ambiguous key mappings like jk
vim.g.lazyvim_python_lsp = "ty" -- Install ty with uv first: uv tool install ty
