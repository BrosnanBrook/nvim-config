-- nvim-autopairs: typing ( [ { " ' inserts the closing pair; Enter between
-- {} opens an indented block; typing the closer just steps over it.
local autopairs = require('nvim-autopairs')

autopairs.setup {
  check_ts = true, -- use treesitter: don't pair inside strings/comments where it'd be wrong
}

-- Accepting a function from the completion menu (Ctrl-y) also adds "()".
local cmp_ok, cmp = pcall(require, 'cmp')
if cmp_ok then
  cmp.event:on('confirm_done', require('nvim-autopairs.completion.cmp').on_confirm_done())
end
