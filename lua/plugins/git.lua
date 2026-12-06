return {
  {
    'lewis6991/gitsigns.nvim',
    opts = {
      on_attach = function(bufnr)
        local gs = require 'gitsigns'
        local function map(mode, l, r) vim.keymap.set(mode, l, r, { buffer = bufnr }) end
        map('n', ']h', function() gs.nav_hunk 'next' end)
        map('n', '[h', function() gs.nav_hunk 'prev' end)
        map('n', '<leader>hs', gs.stage_hunk) -- toggles: stage/unstage
        map('n', '<leader>hr', gs.reset_hunk) -- discard hunk
        map('n', '<leader>hp', gs.preview_hunk_inline)
        map('v', '<leader>hs', function() gs.stage_hunk { vim.fn.line '.', vim.fn.line 'v' } end)
        map('v', '<leader>hr', function() gs.reset_hunk { vim.fn.line '.', vim.fn.line 'v' } end)
      end,
    },
  },
  { 'akinsho/git-conflict.nvim', version = '*', config = true, lazy = false },
  -- {
  --   'sindrets/diffview.nvim',
  --   cmd = { 'DiffviewOpen', 'DiffviewFileHistory' },
  --   keys = {
  --     { '<leader>gd', '<cmd>DiffviewOpen<cr>' },
  --     { '<leader>gD', '<cmd>DiffviewClose<cr>' },
  --     { '<leader>gh', '<cmd>DiffviewFileHistory %<cr>' },
  --   },
  -- },
}
