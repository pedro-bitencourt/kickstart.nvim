return {
  -- Automatically detect indentation style
  { 'NMAC427/guess-indent.nvim', opts = {} },

  { -- Visual undo history browser
    'mbbill/undotree',
    keys = {
      { '<leader>u', vim.cmd.UndotreeToggle, desc = '[U]ndo tree' },
    },
  },

  { -- VimTeX for LaTeX editing
    'lervag/vimtex',
    lazy = false, -- VimTeX relies on its own lazy loading on ft=tex
    init = function()
      vim.g.vimtex_quickfix_mode = 0
      vim.g.vimtex_view_method = 'skim'
      vim.g.vimtex_compiler_method = 'latexmk'
      vim.g.vimtex_view_skim_sync = 1
      vim.g.vimtex_view_skim_activate = 1

      -- Stable server pipe so Skim's reverse-search (cmd-shift-click) can call back into nvim.
      pcall(vim.fn.serverstart, '/tmp/nvim-vimtex.pipe')
    end,
    keys = {
      { ']]', '<plug>(vimtex-]])', desc = 'Next section', ft = 'tex' },
      { '[[', '<plug>(vimtex-[[)', desc = 'Previous section', ft = 'tex' },
      { '][', '<plug>(vimtex-][)', desc = 'Next section end', ft = 'tex' },
      { '[]', '<plug>(vimtex-[])', desc = 'Previous section end', ft = 'tex' },
    },
  },

  { -- Highlight, edit, and navigate code
    'nvim-treesitter/nvim-treesitter',
    config = function()
      local filetypes =
        { 'bash', 'c', 'diff', 'html', 'latex', 'lua', 'luadoc', 'markdown', 'markdown_inline', 'norg', 'python', 'query', 'r', 'vim', 'vimdoc' }
      -- require('nvim-treesitter').install(filetypes)
      vim.api.nvim_create_autocmd('FileType', {
        pattern = filetypes,
        callback = function() pcall(vim.treesitter.start) end,
      })
    end,
  },
}
