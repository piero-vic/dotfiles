return {
  -- Treesitter
  {
    'nvim-treesitter/nvim-treesitter',
    lazy = false,
    build = ':TSUpdate',
    branch = 'main',
    init = function()
      require('nvim-treesitter').install {
        'angular',
        'astro',
        'bash',
        'css',
        'go',
        'html',
        'javascript',
        'kotlin',
        'ledger',
        'lua',
        'markdown',
        'markdown_inline',
        'mermaid',
        'prisma',
        'python',
        'scss',
        'sql',
        'terraform',
        'tsx',
        'typescript',
        'typst',
        'vim',
        'vimdoc',
      }

      vim.api.nvim_create_autocmd('FileType', {
        pattern = { '*' },
        callback = function()
          pcall(vim.treesitter.start)
        end,
      })
    end,
  },

  -- Comments
  {
    'JoosepAlviste/nvim-ts-context-commentstring',
    opts = { enable_autocmd = false },
    config = function(_, opts)
      require('ts_context_commentstring').setup(opts)

      local get_option = vim.filetype.get_option
      ---@diagnostic disable-next-line: duplicate-set-field
      vim.filetype.get_option = function(filetype, option)
        return option == 'commentstring' and require('ts_context_commentstring.internal').calculate_commentstring() or get_option(filetype, option)
      end
    end,
  },
}
