return {
  'NFrid/markdown-togglecheck',
  dependencies = { 'NFrid/treesitter-utils' },
  -- -- toggle checked / create checkbox if it doesn't exist
  -- vim.api.nvim_set_keymap('n', '<leader>nn', require('markdown-togglecheck').toggle)
  -- -- toggle checkbox (it doesn't remember toggle state and always creates [ ])
  -- vim.api.nvim_set_keymap('n', '<leader>nN', require('markdown-togglecheck').toggle_box)
}
