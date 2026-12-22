return {
  'navarasu/onedark.nvim',
  priority = 1000,
  config = function()
    require('onedark').setup{
      -- dark, darker, warm, warmer
      style = 'warm',
      toggle_style_list = {'warm', 'light'},
      toggle_style_key = '<leader>t'
    }
    require('onedark').load()
  end,
}
