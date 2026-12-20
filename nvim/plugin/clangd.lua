if vim.fn.executable('clangd') ~= 1 then return end  -- only active inside a dev shell

vim.lsp.config('clangd', {
  cmd = { 'clangd', '--background-index', '--clang-tidy',
          '--query-driver=/nix/store/**/bin/*' },
  filetypes = { 'c', 'cpp', 'cuda' },        -- barney's HIP kernels are .cu files
  root_markers = { '.clangd', 'compile_commands.json', '.git' },
  capabilities = require('user.lsp').make_client_capabilities(),
})
vim.lsp.enable('clangd')
