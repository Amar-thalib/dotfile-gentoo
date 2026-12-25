return { -- Highlight, edit, and navigate code
  'nvim-treesitter/nvim-treesitter',
  branch = 'main',
  lazy = false,
  build = ':TSUpdate',
  config = function()
    local languages = {
      'lua',
      'python',
      'javascript',
      'typescript',
      'vimdoc',
      'vim',
      'regex',
      'sql',
      'dockerfile',
      'toml',
      'json',
      'go',
      'gitignore',
      'graphql',
      'yaml',
      'make',
      'cmake',
      'markdown',
      'markdown_inline',
      'bash',
      'tsx',
      'css',
      'html',
      'jsdoc',
      'scss',
      'json5',
      'c',
      'cpp',
      'rust',
    }

    local ts = require 'nvim-treesitter'
    ts.setup {}

    -- Pasang parser yang belum ada (async, tidak memblokir startup)
    if ts.install then
      ts.install(languages)
    end

    -- Aktifkan highlight dan indent treesitter untuk filetype yang parsernya tersedia
    vim.api.nvim_create_autocmd('FileType', {
      callback = function(args)
        if pcall(vim.treesitter.start, args.buf) then
          vim.bo[args.buf].indentexpr = "v:lua.require'nvim-treesitter'.indentexpr()"
        end
      end,
    })
  end,
}
