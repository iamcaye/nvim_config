-- Mason installs server binaries; mason-lspconfig maps them to lspconfig names
-- and calls vim.lsp.enable() for every installed server. Per-server settings
-- live in config/lsp.lua.

-- Installed automatically on a fresh machine. Anything else installed from
-- :Mason or :LspInstall is enabled too.
local ensure_installed = {
  'angularls',
  'basedpyright',
  'bashls',
  'clangd',
  'eslint',
  'gopls',
  'html',
  'lua_ls',
  'prismals',
  'rust_analyzer',
  'ts_ls',
}

require('mason').setup()

require('mason-lspconfig').setup({
  ensure_installed = ensure_installed,
  automatic_enable = {
    -- Copilot runs through copilot.vim; enabling the LSP too would duplicate it.
    exclude = { 'copilot' },
  },
})
