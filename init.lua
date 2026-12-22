-- bootstrap lazy.nvim
local lazypath = vim.fn.stdpath("data") .. "/lazy/lazy.nvim"
if not vim.loop.fs_stat(lazypath) then
  vim.fn.system({
    "git",
    "clone",
    "--filter=blob:none",
    "https://github.com/folke/lazy.nvim.git",
    "--branch=stable",
    lazypath,
  })
end
vim.opt.rtp:prepend(lazypath)
vim.g.mapleader = "\\"

-- load plugins
require("lazy").setup("plugins", require("configs.lazy"))

-- basic settings
vim.opt.number = true
vim.opt.relativenumber = true
vim.opt.termguicolors = true
vim.opt.list = true
vim.opt.breakindent = true
 
-- tab spacing
vim.opt.tabstop = 4       -- 1 tab = 4 spasi
vim.opt.shiftwidth = 4    -- Indentasi = 4 spasi
vim.opt.softtabstop = 4   -- Backspace behavior
vim.opt.expandtab = true  -- Gunakan spasi, bukan karakter tab
vim.opt.autoindent = true -- Pertahankan indent baris sebelumnya
vim.opt.smartindent = true -- Tambah indent otomatis untuk bahasa C-like

vim.diagnostic.config({
  signs = true,
  underline = true,
  virtual_text = true,
  update_in_insert = false,
  severity_sort = true,
  float = { border = "rounded", source = "if_many" },
})