if vim.g.did_load_colorscheme_plugin then
  return
end
vim.g.did_load_colorscheme_plugin = true

require('modus-themes').setup {
  style = 'auto', -- follows vim.o.background: dark = Vivendi, light = Operandi
  variants = {
    modus_operandi = 'default',
    modus__vivendi = 'default',
  },
  transparent = false,
  dim_inactive = false,
  styles = {
    comments = { italic = true },
    keywords = { italic = true },
    functions = {},
    variables = {},
  },
}

vim.o.background = 'dark'
vim.cmd.colorscheme('modus')

-- Toggle between light (Operandi) and dark (Vivendi)
vim.keymap.set('n', '<leader>tb', function()
  vim.o.background = vim.o.background == 'dark' and 'light' or 'dark'
  vim.cmd.colorscheme('modus')
end, { desc = 'Toggle Modus light/dark' })
