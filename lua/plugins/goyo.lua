return {
  'junegunn/goyo.vim',
  dependencies = { 'junegunn/limelight.vim' },
  config = function()
    vim.cmd([[
      augroup goyo_and_co
        autocmd! User GoyoEnter Limelight
        autocmd! User GoyoLeave Limelight!
      augroup end
    ]])
  end,
}
