return {
  'nvim-treesitter/nvim-treesitter',
  dependencies = { 'RRethy/nvim-treesitter-endwise' },
  config = function()
    require('nvim-treesitter.configs').setup {
      -- enable syntax highlighting
      highlight = {
        enable = true,
      },
      -- enable indentation
      indent = {
        enable = true,
        disable = { 'ruby', 'vue' }
      },
      -- ensure these language parsers are installed
      ensure_installed = {
        'css',
        'dockerfile',
        'git_rebase',
        'gitattributes',
        'gitcommit',
        'html',
        'javascript',
        'jsdoc',
        'json',
        'json5',
        'lua',
        'make',
        'markdown',
        'ninja',
        'php',
        'python',
        'regex',
        'ruby',
        'scss',
        'sql',
        'tsx',
        'typescript',
        'vue',
        'yaml'
      },
      -- Automatically install missing parsers when entering buffer
      auto_install = true,
    }
  end,
}
