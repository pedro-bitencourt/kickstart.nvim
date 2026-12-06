-- keymaps.lua
--  See `:help map()`
local map = vim.keymap.set

map('n', '<leader>q', vim.diagnostic.setloclist, { desc = 'Open diagnostic [Q]uickfix list' })
map('n', '<leader>x', '<cmd>bdelete!<CR>', { desc = 'Close current buffer' })

-- Exit terminal mode in the builtin terminal with a shortcut that is a bit easier
-- NOTE: This won't work in all terminal emulators/tmux/etc. Try your own mapping
-- or just use <C-\><C-n> to exit terminal mode
map('t', '<Esc><Esc>', '<C-\\><C-n>', { desc = 'Exit terminal mode' })

-- Edit text
map('n', 's', 'cl', { desc = 'Substitute character' })

-- Navigation
map('n', '<Esc>', '<cmd>nohlsearch<CR>')
map('i', 'jk', '<Esc>', { desc = 'Exit insert mode' })
---- Disable arrow keys
map('n', '<left>', '<cmd>echo "Use h to move!!"<CR>')
map('n', '<right>', '<cmd>echo "Use l to move!!"<CR>')
map('n', '<up>', '<cmd>echo "Use k to move!!"<CR>')
map('n', '<down>', '<cmd>echo "Use j to move!!"<CR>')
----  Windows
----  See `:help wincmd` for a list of all window commands
map('n', '<C-h>', '<C-w><C-h>', { desc = 'Move focus to the left window' })
map('n', '<C-l>', '<C-w><C-l>', { desc = 'Move focus to the right window' })
map('n', '<C-j>', '<C-w><C-j>', { desc = 'Move focus to the lower window' })
map('n', '<C-k>', '<C-w><C-k>', { desc = 'Move focus to the upper window' })

-- NOTE: Some terminals have colliding keymaps or are not able to send distinct keycodes
-- map("n", "<C-S-h>", "<C-w>H", { desc = "Move window to the left" })
-- map("n", "<C-S-l>", "<C-w>L", { desc = "Move window to the right" })
-- map("n", "<C-S-j>", "<C-w>J", { desc = "Move window to the lower" })
-- map("n", "<C-S-k>", "<C-w>K", { desc = "Move window to the upper" })
--
--
--

-- Plugin specific keymaps
---- Telescope
local telescope_builtin = require 'telescope.builtin'
map('n', '<leader>sh', telescope_builtin.help_tags, { desc = '[S]earch [H]elp' })
map('n', '<leader>sk', telescope_builtin.keymaps, { desc = '[S]earch [K]eymaps' })
map('n', '<leader>sf', telescope_builtin.find_files, { desc = '[S]earch [F]iles' })
map('n', '<leader>ss', telescope_builtin.builtin, { desc = '[S]earch [S]elect Telescope' })
map({ 'n', 'v' }, '<leader>sw', telescope_builtin.grep_string, { desc = '[S]earch current [W]ord' })
map('n', '<leader>sg', telescope_builtin.live_grep, { desc = '[S]earch by [G]rep' })
map('n', '<leader>sd', telescope_builtin.diagnostics, { desc = '[S]earch [D]iagnostics' })
map('n', '<leader>sr', telescope_builtin.resume, { desc = '[S]earch [R]esume' })
map('n', '<leader>s.', telescope_builtin.oldfiles, { desc = '[S]earch Recent Files ("." for repeat)' })
map('n', '<leader>sc', telescope_builtin.commands, { desc = '[S]earch [C]ommands' })
map('n', '<leader><leader>', telescope_builtin.buffers, { desc = '[ ] Find existing buffers' })
map('n', '<leader>/', function()
  -- Override default behavior and theme when searching
  -- You can pass additional configuration to Telescope to change the theme, layout, etc.
  telescope_builtin.current_buffer_fuzzy_find(require('telescope.themes').get_dropdown {
    winblend = 10,
    previewer = false,
  })
end, { desc = '[/] Fuzzily search in current buffer' })
map(
  'n',
  '<leader>s/',
  -- It's also possible to pass additional configuration options.
  --  See `:help telescope.builtin.live_grep()` for information about particular keys
  function()
    telescope_builtin.live_grep {
      grep_open_files = true,
      prompt_title = 'Live Grep in Open Files',
    }
  end,
  { desc = '[S]earch [/] in Open Files' }
)
map('n', '<leader>sn', function()
  -- Shortcut for searching your Neovim configuration files
  telescope_builtin.find_files { cwd = vim.fn.stdpath 'config' }
end, { desc = '[S]earch [N]eovim files' })

-- Mini plugin environment
---- Files
vim.keymap.set('n', '<leader>e', function()
  --Bind <leader>e to open the file explorer
  require('mini.files').open()
end, { desc = 'Open [E]xplorer (mini.files)' })
---- Buffer tabline
vim.keymap.set('n', '[b', '<cmd>bprevious<CR>', { desc = 'Previous buffer' })
vim.keymap.set('n', ']b', '<cmd>bnext<CR>', { desc = 'Next buffer' })
vim.keymap.set('n', 'H', '<cmd>bprevious<CR>', { desc = 'Previous buffer' })
vim.keymap.set('n', 'L', '<cmd>bnext<CR>', { desc = 'Next buffer' })

-- - saiw) - [S]urround [A]dd [I]nner [W]ord [)]Paren
-- - sd'   - [S]urround [D]elete [']quotes
-- - sr)'  - [S]urround [R]eplace [)] [']
