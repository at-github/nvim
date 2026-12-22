return {
  'mfussenegger/nvim-lint',
  config = function()
    local lint = require 'lint'
    local linters = lint.linters

    -- JS
    linters.eslint.cmd = '/usr/local/bin/eslint'
    local eslint = require('lint.linters.eslint')
    -- Ajoutée devant les arguments par défaut (--format json --stdin…), que
    -- nvim-lint attend pour lire la sortie d'ESLint
    eslint.args = vim.list_extend({
      '--config',
      '/home/tarik/.config/nvim/eslint.config.js',
    }, eslint.args)

    -- PHP
    linters.phpcs.cmd = '/home/tarik/.config/composer/vendor/bin/phpcs'
    local phpcs = require('lint.linters.phpcs')
    phpcs.args = {
      '-q',
      '--standard=/home/tarik/.config/nvim/standard.xml',
      '--extensions=php',
      '--report=json',
      '-'
    }

    -- All
    lint.linters_by_ft = {
      javascript = {'eslint'},
      typescript = {'eslint'},
      typescriptreact = {'eslint'},
      php = {'phpcs'},
      ruby = {'ruby'},
      vue = {'eslint'}
    }

    local ESLINT_CONFIG_FILES = {
      'eslint.config.js', 'eslint.config.mjs', 'eslint.config.cjs', 'eslint.config.ts',
    }

    -- Le projet a sa propre config ESLint : le LSP eslint s'en charge, nvim-lint
    -- (config personnelle) ne doit pas doubler ni contredire ses alertes
    local function has_project_eslint_config(bufnr)
      local dir = vim.fs.dirname(vim.api.nvim_buf_get_name(bufnr))

      return #vim.fs.find(ESLINT_CONFIG_FILES, { path = dir, upward = true }) > 0
    end

    vim.api.nvim_create_autocmd({ 'BufEnter', 'BufWritePost', 'InsertLeave' }, {
      callback = function(args)
        local names = vim.tbl_filter(function(name)
          return name ~= 'eslint' or not has_project_eslint_config(args.buf)
        end, lint.linters_by_ft[vim.bo[args.buf].filetype] or {})

        lint.try_lint(names)
      end,
    })
  end,
}
