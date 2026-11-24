-- Options are automatically loaded before lazy.nvim startup
-- Default options that are always set: https://github.com/LazyVim/LazyVim/blob/main/lua/lazyvim/config/options.lua
-- Add any additional options here

local opt = vim.opt
local global = vim.g

-- Use clipboard
opt.clipboard = "unnamedplus"

-- Wayland clipboard integration (wl-clipboard)
vim.g.clipboard = {
  name = "wl-clipboard",
  copy = {
    ["+"] = "wl-copy --foreground --type text/plain",
    ["*"] = "wl-copy --foreground --primary --type text/plain",
  },
  paste = {
    ["+"] = "wl-paste --no-newline",
    ["*"] = "wl-paste --no-newline --primary",
  },
  -- Keep foreground wl-copy asynchronous so yanking does not wait for it to exit.
  cache_enabled = 1,
}

-- Theme: gruvbox-baby
vim.g.gruvbox_baby_background_color = "dark"
vim.g.gruvbox_baby_transparent_mode = true

-- Word wrapping
opt.wrap = true
opt.breakindent = true
opt.linebreak = true
-- opt.showbreak = string.rep(" ", 3) -- Make it so that long lines wrap smartly

-- Root NeoTree
vim.g.root_spec = { "cwd" }

-- Autoformat
vim.g.autoformat = false

-- LSP Server to use for Python.
-- Set to "basedpyright" to use basedpyright instead of pyright.
vim.g.lazyvim_python_lsp = "pyright"
vim.g.lazyvim_python_ruff = "ruff_lsp"

vim.opt.spell = false
vim.opt.conceallevel = 0

vim.opt.tabstop = 2
vim.opt.shiftwidth = 2
