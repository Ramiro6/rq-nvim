-- Options are automatically loaded before lazy.nvim startup
-- Default options that are always set: https://github.com/LazyVim/LazyVim/blob/main/lua/lazyvim/config/options.lua
-- Add any additional options here

-- Optimizaciones para monorepos
vim.opt.updatetime = 1000 -- Aumentar tiempo de actualización (default: 250ms)
vim.opt.timeoutlen = 500 -- Reducir timeout para keymaps
vim.opt.redrawtime = 1500 -- Aumentar tiempo de redraw para archivos grandes
vim.opt.synmaxcol = 200 -- Limitar syntax highlighting a 200 columnas
vim.opt.lazyredraw = true -- Activar lazy redraw
