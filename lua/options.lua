local opt = vim.opt

-- Leader must be set before lazy.nvim loads plugins
vim.g.mapleader = ','

-- basic settings
opt.encoding = 'utf-8'
opt.completeopt = 'menuone,noselect'
opt.mouse = 'a'

-- Display
opt.synmaxcol = 300 -- stop syntax highlight after x lines for performance
-- There are six methods to select folds:
-- 	manual		manually define folds
-- 	indent		more indent means a higher fold level
-- 	expr		specify an expression to define folds
-- 	syntax		folds defined by syntax highlighting
-- 	diff		folds for unchanged text
-- 	marker		folds defined by markers in the text
opt.foldmethod = 'manual' -- use language syntax to generate folds
opt.showbreak = '↪' -- character to show when line is broken
opt.signcolumn = 'yes'
opt.termguicolors = true
vim.cmd([[
  au BufReadPost * if line("'\"") > 1 && line("'\"") <= line("$") | exe "normal! g'\"" | endif
]])
opt.spelllang = 'en,fr'
opt.spell = true

-- Sidebar
opt.number = true
opt.numberwidth = 3 -- always reserve 3 spaces for line number
-- Diagnostic symbols in the sign column (gutter)
vim.diagnostic.config({
  signs = {
    text = {
      [vim.diagnostic.severity.ERROR] = ' ',
      [vim.diagnostic.severity.WARN] = ' ',
      [vim.diagnostic.severity.HINT] = '󰋇 ',
      [vim.diagnostic.severity.INFO] = ' ',
    },
  },
})
-- Search
opt.ignorecase = true -- ignore letter case when searching
opt.smartcase = true -- case insentive unless capitals used in search

-- Indentation
opt.smartindent = true
opt.tabstop = 2 -- 1 tab = 2 spaces
opt.shiftwidth = 2 -- indentation rule
opt.expandtab = true -- expand tab to spaces
opt.autoindent = true

vim.cmd([[
  augroup tab_for_4_spaces
    autocmd FileType python setlocal ts=4 sts=4 sw=4 expandtab
    autocmd FileType php setlocal ts=4 sts=4 sw=4 expandtab
    autocmd FileType make setlocal ts=4 sts=4 sw=4 expandtab
    autocmd FileType yaml setlocal ts=4 sts=4 sw=4 expandtab
  augroup end

  augroup vue_indent
    autocmd FileType vue setlocal nosmartindent autoindent indentexpr=HtmlIndent()
  augroup end

  augroup un_explicit_files
    autocmd BufRead,BufNewFile *.js.erb setfiletype javascript.erb
    autocmd BufRead,BufNewFile *.css.erb setfiletype css.erb
    autocmd BufRead,BufNewFile *.env.* setfiletype sh
  augroup end
]])

-- Backspace
opt.backspace = 'indent,eol,start' -- backspace works on every char in insert mode
opt.iskeyword:append('-')
opt.iskeyword:append('$')

-- Cursor
opt.cursorline = true

-- Clipboard
opt.clipboard:append('unnamedplus')

-- Split
opt.splitright = true
opt.splitbelow = true

-- Preview README.md
-- Way found here: https://dev.to/____marcell/how-to-create-an-ui-menu-in-neovim-2k6a
local status = pcall(require, "plenary.popup")
local buffer_id

function ShowPopup(content, cb)
  local height = 20
  local width = 60
  local borderchars = { "─", "│", "─", "│", "╭", "╮", "╯", "╰" }

  -- https://github.com/nvim-lua/plenary.nvim/blob/master/lua/plenary/popup/init.lua
  buffer_id = popup.create(content, {
        title = "My Neovim README",
        line = math.floor(((vim.o.lines - height) / 2) - 1),
        col = math.floor((vim.o.columns - width) / 2),
        maxwidth = width,
        maxheight = height,
        borderchars = borderchars,
        callback = cb,
  })

  local buffer = vim.api.nvim_win_get_buf(buffer_id)
  vim.api.nvim_buf_set_keymap(buffer, "n", "q", "<cmd>lua CloseMenu()<CR>", { silent=false })
  vim.api.nvim_command('set ft=markdown')
end

function CloseMenu()
  vim.api.nvim_win_close(buffer_id, true)
end

function PreviewReadme()
  local readme_path = "/home/tarik/.config/nvim/README.md"
  local content = vim.fn.readfile(readme_path)

  ShowPopup(content)
end
