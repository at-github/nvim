-- Parsers installed at startup (no-op when already installed)
local PARSERS = {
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
  'yaml',
}

-- Filetypes keeping Vim's own indentation (treesitter indent is experimental)
local INDENT_DISABLED = { 'ruby', 'vue' }

return {
  'nvim-treesitter/nvim-treesitter',
  branch = 'main',
  lazy = false, -- lazy-loading is not supported
  build = ':TSUpdate',
  dependencies = { 'RRethy/nvim-treesitter-endwise' },
  config = function()
    require('nvim-treesitter').install(PARSERS)

    -- Highlighting and indentation for every filetype with an installed parser
    vim.api.nvim_create_autocmd('FileType', {
      callback = function(args)
        local lang = vim.treesitter.language.get_lang(args.match)
        if not lang or not vim.treesitter.language.add(lang) then
          return
        end

        vim.treesitter.start(args.buf, lang)
        if not vim.tbl_contains(INDENT_DISABLED, args.match) then
          vim.bo[args.buf].indentexpr = "v:lua.require'nvim-treesitter'.indentexpr()"
        end
      end,
    })
  end,
}
