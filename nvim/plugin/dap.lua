-- Debugging with nvim-dap + gdb (gdb >= 14 has a built-in DAP server).
-- gdb comes from the project's dev shell, so start nvim inside it (direnv).
--
-- Start:   \dc (or F5): asks for the executable, e.g. cmake-build-debug/hayStack/hsViewer
-- Again:   \dl re-runs the last session with the same program and args
-- Note: build with the debug preset first (cmake --build --preset debug).
local dap = require('dap')
local dapui = require('dapui')

---------------------------------------------------------------- adapter ----
dap.adapters.gdb = {
  type = 'executable',
  command = 'gdb',
  args = { '--interpreter=dap', '--eval-command', 'set print pretty on' },
}

---------------------------------------------------------- configurations ----
local last_program, last_args = nil, ''

local function pick_program()
  local default = last_program or (vim.fn.getcwd() .. '/cmake-build-debug/')
  last_program = vim.fn.input('Executable: ', default, 'file')
  return last_program
end

local function pick_args()
  last_args = vim.fn.input('Arguments: ', last_args)
  return vim.split(last_args, ' +', { trimempty = true })
end

local configs = {
  {
    name = 'Launch executable (gdb)',
    type = 'gdb',
    request = 'launch',
    program = pick_program,
    args = pick_args,
    cwd = '${workspaceFolder}',
    stopAtBeginningOfMainSubprogram = false,
  },
  {
    name = 'Attach to running process (gdb)',
    type = 'gdb',
    request = 'attach',
    pid = require('dap.utils').pick_process,
    cwd = '${workspaceFolder}',
  },
}
-- barney's HIP files are .cu (filetype "cuda"). gdb debugs their host side.
-- To step into GPU kernels you'd need ROCm's rocgdb instead.
for _, ft in ipairs { 'c', 'cpp', 'cuda' } do
  dap.configurations[ft] = configs
end

---------------------------------------------------------------------- UI ----
dapui.setup()
require('nvim-dap-virtual-text').setup {}

-- open the UI when a session starts, close it when the session ends
dap.listeners.after.event_initialized['dapui'] = dapui.open
dap.listeners.before.event_terminated['dapui'] = dapui.close
dap.listeners.before.event_exited['dapui'] = dapui.close

vim.fn.sign_define('DapBreakpoint', { text = '●', texthl = 'DiagnosticError' })
vim.fn.sign_define('DapBreakpointCondition', { text = '◆', texthl = 'DiagnosticWarn' })
vim.fn.sign_define('DapStopped', { text = '▶', texthl = 'DiagnosticOk', linehl = 'Visual' })

----------------------------------------------------------------- keymaps ----
local function map(lhs, rhs, desc)
  vim.keymap.set('n', lhs, rhs, { silent = true, desc = desc })
end

map('<leader>db', dap.toggle_breakpoint, '[d]ebug toggle [b]reakpoint')
map('<leader>dB', function()
  dap.set_breakpoint(vim.fn.input('Condition: '))
end, '[d]ebug conditional [B]reakpoint')
map('<leader>dc', dap.continue, '[d]ebug start / [c]ontinue')
map('<leader>dl', dap.run_last, '[d]ebug run [l]ast')
map('<leader>do', dap.step_over, '[d]ebug step [o]ver')
map('<leader>di', dap.step_into, '[d]ebug step [i]nto')
map('<leader>dO', dap.step_out, '[d]ebug step [O]ut')
map('<leader>dC', dap.run_to_cursor, '[d]ebug run to [C]ursor')
map('<leader>dq', dap.terminate, '[d]ebug [q]uit (terminate)')
map('<leader>du', dapui.toggle, '[d]ebug toggle [u]i')
map('<leader>dr', dap.repl.toggle, '[d]ebug toggle [r]epl')
map('<leader>de', dapui.eval, '[d]ebug [e]valuate expression under cursor')

-- IDE-style function keys
map('<F5>', dap.continue, 'debug start / continue')
map('<F9>', dap.toggle_breakpoint, 'debug toggle breakpoint')
map('<F10>', dap.step_over, 'debug step over')
map('<F11>', dap.step_into, 'debug step into')
map('<F12>', dap.step_out, 'debug step out')
