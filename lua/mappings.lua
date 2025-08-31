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
-- LSP
map('n', 'go', C'Pick lsp scope="document_symbol"', 'LSP Document Symbols')
map('n', 'gd', C'Pick lsp scope="definition"', 'LSP Definition')
map('n', 'gr', C'Pick lsp scope="references"', 'LSP References')
map('n', 'gO', C'Pick lsp scope="workspace_symbol"', 'LSP Workspace Symbols')

map('i', 'jk', '<Esc>', opts)
map('n', '<Leader>w', ':update<CR>', 'Save current buffer', opts)
map('n', '<Leader>q', ':quit<CR>', 'Quit', opts)

map('n', '<Leader><Leader>', ':b#<CR>', 'Alternate buffer', opts)
map('n', '<Leader>k', ':bd<CR>', 'Kill current buffer', opts)
map('n', '<Leader>o', ':only<CR>', 'Kill other buffers', opts)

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

map('n', '<A-h>', '<cmd>TmuxNavigateLeft<CR>', 'Tmux Left')
map('n', '<A-j>', '<cmd>TmuxNavigateDown<CR>', 'Tmux Down')
map('n', '<A-k>', '<cmd>TmuxNavigateUp<CR>', 'Tmux Up')
map('n', '<A-l>', '<cmd>TmuxNavigateRight<CR>', 'Tmux Right')
map('n', '<A-\\>', '<cmd>TmuxNavigatePrevious<CR>', 'Tmux Previous')


-- Terminal
map('t', '<Esc>', '<C-\\><C-n>', 'Escape Terminal')
map('t', '<Leader>k', ':bd!<CR>', 'Kill current buffer', opts)

map("n", "<leader>tj",
function ()
    vim.cmd.vnew()
    vim.cmd.term()
    vim.cmd.wincmd("J")
    vim.api.nvim_win_set_height(0,10)
end, 'Terminal Below')

map("n", "<leader>tl",
function ()
    vim.cmd.vnew()
    vim.cmd.term()
    vim.cmd.wincmd("L")
    vim.api.nvim_win_set_width(0,60)
end, 'Terminal Right')

map("t", "<M-l>", "<cmd>wincmd l<cr>", 'Focus Left')
map("t", "<M-k>", "<cmd>wincmd k<cr>", 'Focus Up')
map("t", "<M-j>", "<cmd>wincmd j<cr>", 'Focus Down')
map("t", "<M-h>", "<cmd>wincmd h<cr>", 'Focus Right')

map("n", "<leader>fe",
function()
    MiniPick.start({source = {items = vim.fn.readdir(vim.fn.expand('%:p:h')), label = function(item) return item.path end}})
end, 'Find file in CWD')

