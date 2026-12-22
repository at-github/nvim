return {
  'glepnir/lspsaga.nvim',
  config = function()
    local saga = require'lspsaga'
    saga.setup({
      -- Code action available: wand at end of line, sign column left to diagnostics
      ui = { code_action = ' 󰁨' },
      lightbulb = { sign = false },
    })
  end,
}
