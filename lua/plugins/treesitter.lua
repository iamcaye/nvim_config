local treesitter = require('nvim-treesitter')

treesitter.setup({
  install_dir = vim.fn.stdpath('data') .. '/site',
})

-- Parser names (not filetypes). Run :TSInstallConfigured after changing.
local languages = {
  'angular',
  'bash',
  'c',
  'css',
  'diff',
  'gitcommit',
  'go',
  'html',
  'javascript',
  'json',
  'lua',
  'luadoc',
  'markdown',
  'markdown_inline',
  'prisma',
  'python',
  'query',
  'scss',
  'toml',
  'tsx',
  'typescript',
  'vim',
  'vimdoc',
  'yaml',
}

vim.api.nvim_create_user_command('TSInstallConfigured', function()
  treesitter.install(languages)
end, { desc = 'Install configured Treesitter parsers' })

-- Start Treesitter for any buffer whose filetype has an installed parser.
vim.api.nvim_create_autocmd('FileType', {
  group = vim.api.nvim_create_augroup('caye_treesitter', { clear = true }),
  callback = function(args)
    local lang = vim.treesitter.language.get_lang(args.match)
    if not lang or not vim.treesitter.language.add(lang) then
      return
    end
    vim.treesitter.start(args.buf, lang)
    if args.match ~= 'ruby' then
      vim.bo[args.buf].indentexpr = "v:lua.require'nvim-treesitter'.indentexpr()"
    end
  end,
})

-- Pin enclosing function/class/block headers at the top of the window.
require('treesitter-context').setup({
  max_lines = 3,
  multiline_threshold = 1,
  trim_scope = 'outer',
})
