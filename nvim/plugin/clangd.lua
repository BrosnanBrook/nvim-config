-- clangd ships with this config (clang-tools in nix/neovim-overlay.nix).
-- Per-project compiler flags come from compile_commands.json; point clangd at it
-- with a .clangd file in the project root (CompileFlags: CompilationDatabase: <build dir>).
if vim.fn.executable('clangd') ~= 1 then return end

vim.lsp.config('clangd', {
  cmd = { 'clangd', '--background-index', '--clang-tidy',
          '--query-driver=/nix/store/**/bin/*' },
  filetypes = { 'c', 'cpp', 'cuda' },        -- barney's HIP kernels are .cu files
  root_markers = { '.clangd', 'compile_commands.json', '.git' },
  capabilities = require('user.lsp').make_client_capabilities(),
})
vim.lsp.enable('clangd')
