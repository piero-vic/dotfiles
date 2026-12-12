return {
  -- Additional lua configuration, makes nvim stuff amazing!
  {
    'folke/lazydev.nvim',
    ft = 'lua',
    opts = {
      library = {
        { path = '${3rd}/luv/library', words = { 'vim%.uv' } },
      },
    },
  },

  -- Main LSP Configuration
  {
    'neovim/nvim-lspconfig',
    dependencies = {
      -- Adds LSP completion capabilities
      'saghen/blink.cmp',
    },
    init = function()
      vim.api.nvim_create_autocmd('LspAttach', {
        group = vim.api.nvim_create_augroup('lsp-attach', { clear = true }),
        callback = function(event)
          local map = function(mode, rhs, lhs)
            vim.keymap.set(mode, rhs, lhs, { buffer = event.buf })
          end

          -- Extended defaults
          map('n', 'K', function()
            vim.lsp.buf.hover { border = 'rounded', max_width = 120 }
          end)
          map('n', 'grr', require('telescope.builtin').lsp_references)
          map('n', 'gri', require('telescope.builtin').lsp_implementations)
          map('n', 'grt', require('telescope.builtin').lsp_type_definitions)
          map('n', 'gO', require('telescope.builtin').lsp_document_symbols)
          map({ 'i', 's' }, '<C-s>', function()
            vim.lsp.buf.signature_help { border = 'rounded' }
          end)

          -- Extras
          map('n', 'gd', require('telescope.builtin').lsp_definitions)
          map('n', 'grd', vim.lsp.buf.declaration)
          map({ 'n', 'x' }, 'gq', function()
            vim.lsp.buf.format { async = true }
          end)

          -- Diagnostics
          map('n', '<C-w>d', function()
            vim.diagnostic.open_float { border = 'rounded', source = true }
          end)
        end,
      })

      vim.lsp.config('*', {
        capabilities = require('blink.cmp').get_lsp_capabilities(),
      })

      vim.lsp.enable {
        'astro',
        'bashls',
        'biome',
        'cssls',
        'gopls',
        'jsonls',
        'kotlin_lsp',
        'ltex_plus',
        'lua_ls',
        'marksman',
        'tailwindcss',
        'templ',
        'tinymist',
        'ts_ls',
        'yamlls',
      }
    end,
  },
}
