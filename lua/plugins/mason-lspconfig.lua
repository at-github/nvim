return {
  'williamboman/mason-lspconfig.nvim',
  dependencies = { 'williamboman/mason.nvim', 'neovim/nvim-lspconfig' },
  config = function()
    local mason_lspconfig = require'mason-lspconfig'
    mason_lspconfig.setup({
      ensure_installed = {
        'cssls',
        'dockerls',
        'eslint',
        'html',
        'intelephense',
        'jsonls',
        'lua_ls',
        'marksman',
        'pylsp',
        'basedpyright',
        'ruby_lsp',
        'solargraph',
        'sqlls',
        'tailwindcss',
        'ts_ls',
        'vue_ls',
        'yamlls'
      },
      automatic_enable = true,
    })
  end,
}
