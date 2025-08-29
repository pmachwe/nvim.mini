-- Basic mappings

local map = function(mode, lhs, rhs, desc, opts)
  opts = opts or {}
  opts.desc = desc
  vim.keymap.set(mode, lhs, rhs, opts)
end

local L = function (key) return "<leader>" .. key end
local C = function (cmd) return "<Cmd>" .. cmd .. "<CR>" end

map('n', L'ff', C'Pick files', 'Find file')
map('n', L'fb', C'Pick buffers', 'Find buffer')
map('n', L'fg', C'Pick grep', 'Grep')
map('n', L'fh', C'Pick help', 'Help Tags')

map('n', '<Leader>w', ':update<CR>', opts)
map('n', '<Leader>q', ':quit<CR>', opts)

map('n', '<Leader><Leader>', ':b#<CR>', opts)
map('n', '<Leader>k', ':bd<CR>', opts)
map('n', '<Leader>o', ':only<CR>', opts)

map('n', 'U', '<C-u>', opts)
map('n', 'D', '<C-d>', opts)

map('', '<A-l>', '<C-w>l', opts)
map('', '<A-k>', '<C-w>k', opts)
map('', '<A-j>', '<C-w>j', opts)
map('', '<A-h>', '<C-w>h', opts)

-- Quickfix
map('n', '<leader>qo', ':copen<CR>', opts)
map('n', '<leader>qc', ':cclose<CR>', opts)
map('n', '<leader>qn', ':cnext<CR>', opts)
map('n', '<leader>qp', ':cprevious<CR>', opts)
map('n', '<leader>ql', ':clast<CR>', opts)
map('n', '<leader>qf', ':cfirst<CR>', opts)
map('n', '<leader>qh', ':chistory<CR>', opts)
map('n', '<A-n>', ':cnext<CR>', opts)
map('n', '<A-p>', ':cprevious<CR>', opts)

-- ToggleTerm
-- map('n', '\\t', ':ToggleTerm<CR>', opts)
-- map('t', '<C-\\><C-n>\\t', ':ToggleTerm<CR>', opts)
-- map('t', '<Esc>', '<C-\\><C-n>', opts)

-- Paste and indent
map('n', 'p', 'p=`]', opts)

-- Move between buffers (inspired by Lazyvim)
map('n', 'H', ':bnext<CR>', opts)
map('n', 'L', ':bprevious<CR>', opts)
