return {
  'neovim/nvim-lspconfig',
  dependencies = { 'hrsh7th/cmp-nvim-lsp' },
  config = function()
    local cmp_nvim_lsp = require'cmp_nvim_lsp'

    local keymap = vim.keymap -- for conciseness

    -- enable keybinds only for when lsp server available
    local on_attach = function(client, bufnr)
      -- keybind options
      local opts = { noremap = true, silent = true, buffer = bufnr }

      -- set keybinds
      keymap.set("n", "gf", "<cmd>Lspsaga lsp_finder<CR>", opts) -- show definition, references
      keymap.set("n", "gD", "<Cmd>lua vim.lsp.buf.declaration()<CR>", opts) -- got to declaration
      keymap.set("n", "gd", "<cmd>Lspsaga peek_definition<CR>", opts) -- see definition and make edits in window
      keymap.set("n", "gi", "<cmd>lua vim.lsp.buf.implementation()<CR>", opts) -- go to implementation
      keymap.set("n", "<leader>ca", "<cmd>Lspsaga code_action<CR>", opts) -- see available code actions
      keymap.set("n", "<leader>rn", "<cmd>Lspsaga rename<CR>", opts) -- smart rename
      keymap.set("n", "<leader>D", "<cmd>Lspsaga show_line_diagnostics<CR>", opts) -- show  diagnostics for line
      keymap.set("n", "<leader>d", "<cmd>Lspsaga show_cursor_diagnostics<CR>", opts) -- show diagnostics for cursor
      keymap.set("n", "[d", "<cmd>Lspsaga diagnostic_jump_prev<CR>", opts) -- jump to previous diagnostic in buffer
      keymap.set("n", "]d", "<cmd>Lspsaga diagnostic_jump_next<CR>", opts) -- jump to next diagnostic in buffer
      keymap.set("n", "K", "<cmd>Lspsaga hover_doc<CR>", opts) -- show documentation for what is under cursor
      keymap.set("n", "<leader>s", "<cmd>LSoutlineToggle<CR>", opts) -- see outline on right hand side
      keymap.set("n", "<space>f", "<cmd>lua vim.lsp.buf.format {async = true}<CR>", opts) -- format current buffer
    end

    -- used to enable autocompletion (assign to every lsp server config)
    local capabilities = cmp_nvim_lsp.default_capabilities()

    -- Change the Diagnostic symbols in the sign column (gutter)
    local signs = { Error = " ", Warn = " ", Hint = "󰋇 ", Info = " " }
    for type, icon in pairs(signs) do
      local hl = "DiagnosticSign" .. type
      vim.fn.sign_define(hl, { text = icon, texthl = hl, numhl = "" })
    end

    -- Lsp list: https://github.com/neovim/nvim-lspconfig/blob/master/doc/server_configurations.md

    vim.lsp.config('ts_ls', {
      capabilities = capabilities,
      on_attach = on_attach,
      filetypes = { 'javascript', 'javascriptreact', 'typescript', 'typescriptreact', 'vue' },
      init_options = {
        plugins = {
          {
            name = '@vue/typescript-plugin',
            location = vim.fn.expand('~/.local/share/nvim/mason/packages/vue-language-server/node_modules/@vue/typescript-plugin'),
            languages = { 'javascript', 'typescript', 'vue' },
          },
        },
      },
    })

    vim.lsp.config('vue_ls', {
      capabilities = capabilities,
      on_attach = on_attach,
      filetypes = {'vue'},
    })

    vim.lsp.config('html', {
      capabilities = capabilities,
      on_attach = on_attach,
    })

    vim.lsp.config('cssls', {
      capabilities = capabilities,
      on_attach = on_attach,
    })

    vim.lsp.config('tailwindcss', {
      capabilities = capabilities,
      on_attach = on_attach,
    })

    vim.lsp.config('lua_ls', {
      capabilities = capabilities,
      on_attach = on_attach,
      settings = { -- custom settings for lua
        Lua = {
          -- make the language server recognize "vim" global
          diagnostics = {
            globals = { "vim" },
          },
          workspace = {
            -- make language server aware of runtime files
            library = {
              [vim.fn.expand("$VIMRUNTIME/lua")] = true,
              [vim.fn.stdpath("config") .. "/lua"] = true,
            },
          },
        },
      },
    })

    vim.lsp.config('dockerls', {
      capabilities = capabilities,
      on_attach = on_attach,
    })

    -- Config ESLint du projet (trouvée par le serveur) ; pour les projets sans
    -- config, nvim-lint prend le relais avec la config personnelle
    vim.lsp.config('eslint', {
      capabilities = capabilities,
      on_attach = on_attach,
    })

    vim.lsp.config('jsonls', {
      capabilities = capabilities,
      on_attach = on_attach,
    })

    vim.lsp.config('marksman', {
      capabilities = capabilities,
      on_attach = on_attach,
    })

    vim.lsp.config('phpactor', {
      capabilities = capabilities,
      on_attach = on_attach,
      init_options = {
        ["language_server_phpstan.enabled"] = false,
        ["language_server_psalm.enabled"] = false,
      }
    })

    vim.lsp.config('intelephense', {
      capabilities = capabilities,
      on_attach = on_attach,
      flags = {
        debounce_text_changes = 150,
      },
    })

    vim.lsp.config('ruby_lsp', {
      capabilities = capabilities,
      on_attach = on_attach,
    })

    vim.lsp.config('solargraph', {
      capabilities = capabilities,
      on_attach = on_attach,
    })

    vim.lsp.config('sqlls', {
      capabilities = capabilities,
      on_attach = on_attach,
    })

    vim.lsp.config('yamlls', {
      capabilities = capabilities,
      on_attach = on_attach,
    })

    -- Python: ruff lints, formats and sorts imports, basedpyright handles the rest
    vim.lsp.config('ruff', {
      capabilities = capabilities,
      on_attach = on_attach,
    })

    vim.lsp.config('basedpyright', {
      capabilities = capabilities,
      on_attach = on_attach,
      settings = {
        basedpyright = {
          -- Imports are organized by ruff
          disableOrganizeImports = true,
          -- Real type errors only, style and unused code are left to ruff
          analysis = {
            typeCheckingMode = 'standard',
            -- Already reported by ruff
            diagnosticSeverityOverrides = {
              reportUndefinedVariable = 'none', -- ruff F821
              reportUnusedExpression = 'none', -- ruff B018
            },
          },
        },
      }
    })
  end,
}
