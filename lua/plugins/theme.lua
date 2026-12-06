-- Default colorscheme.
-- To change it, swap 'gruvbox' below for any installed theme name
-- (see lua/plugins/all-themes.lua for the full list), or switch live
-- without editing files via <leader>st (the Telescope theme picker).
--
return {
  'ellisonleao/gruvbox.nvim',
  priority = 1000, -- load before other plugins so UI starts themed
  lazy = false,
  config = function() vim.cmd.colorscheme 'retrobox' end,
}
