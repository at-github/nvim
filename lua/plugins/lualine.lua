local one_monokai = {
  fg = '#abb2bf',
  bg = '#282c34',
  green = '#98c379',
  yellow = '#e5c07b',
  purple = '#c678dd',
  orange = '#d19a66',
  red = '#e06c75',
  aqua = '#61afef',
}

-- Plain background, only the mode text color changes
local function mode_theme(mode_color)
  return {
    a = { fg = mode_color, bg = one_monokai.bg, gui = 'bold' },
    b = { fg = one_monokai.fg, bg = one_monokai.bg },
    c = { fg = one_monokai.fg, bg = one_monokai.bg },
  }
end

local sections = {
  lualine_a = { 'mode' },
  lualine_b = {
    { 'branch', icon = '' },
    {
      'diff',
      symbols = { added = '✔ ', modified = '🟓 ', removed = '🗶 ' },
      diff_color = {
        added = { fg = one_monokai.green },
        modified = { fg = one_monokai.yellow },
        removed = { fg = one_monokai.red },
      },
    },
  },
  lualine_c = {
    -- Center file name and diagnostics
    '%=',
    { 'filename', path = 1 },
    {
      'diagnostics',
      diagnostics_color = {
        error = { fg = one_monokai.red },
        warn = { fg = one_monokai.yellow },
        info = { fg = one_monokai.fg },
        hint = { fg = one_monokai.aqua },
      },
    },
  },
  lualine_x = {
    { 'lsp_status', color = { fg = one_monokai.purple, gui = 'bold' } },
    {
      'filetype',
      color = { fg = one_monokai.red, gui = 'bold' },
      -- Title case
      fmt = function(name)
        return (name:gsub('^%l', string.upper))
      end,
    },
    { 'encoding', color = { fg = one_monokai.orange, gui = 'italic' } },
  },
  lualine_y = {
    { 'location', color = { fg = one_monokai.green, gui = 'bold' } },
  },
  lualine_z = {
    { 'progress', color = { fg = one_monokai.aqua, gui = 'bold' } },
  },
}

return {
  'nvim-lualine/lualine.nvim',
  dependencies = { 'nvim-tree/nvim-web-devicons' },
  opts = {
    options = {
      theme = {
        normal = mode_theme(one_monokai.green),
        insert = mode_theme(one_monokai.fg),
        visual = mode_theme(one_monokai.purple),
        replace = mode_theme(one_monokai.red),
        command = mode_theme(one_monokai.aqua),
        inactive = mode_theme(one_monokai.fg),
      },
      component_separators = '',
      section_separators = '',
    },
    sections = sections,
    inactive_sections = sections,
  },
}
