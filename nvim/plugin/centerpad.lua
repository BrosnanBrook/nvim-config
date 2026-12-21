-- centerpad.nvim: centers the current buffer by opening empty scratch
-- buffers on either side. No setup() needed; it provides :Centerpad.
--   :Centerpad          toggle with default padding (36 columns each side)
--   :Centerpad 20       20 columns on both sides
--   :Centerpad 10 30    10 left, 30 right
vim.keymap.set('n', '<leader>z', '<cmd>Centerpad<cr>', { silent = true, desc = 'Toggle centerpad ([z]en)' })
