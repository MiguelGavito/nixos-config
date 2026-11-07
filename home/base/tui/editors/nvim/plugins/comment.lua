require('Comment').setup()
-- Desactivar continuación automática de comentarios
vim.opt.formatoptions:remove({ "r", "o" })
