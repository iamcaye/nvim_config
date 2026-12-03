local config_dir = vim.fn.fnamemodify(debug.getinfo(1, 'S').source:sub(2), ':p:h:h')
vim.opt.runtimepath:prepend(config_dir)

local mason_setup_called = false
local mason_lspconfig_opts

package.loaded['config.mason'] = nil
package.loaded['mason'] = nil
package.loaded['mason-lspconfig'] = nil
package.preload['mason'] = function()
  return {
    setup = function()
      mason_setup_called = true
    end,
  }
end
package.preload['mason-lspconfig'] = function()
  return {
    setup = function(opts)
      assert(mason_setup_called, 'mason must be set up before mason-lspconfig')
      mason_lspconfig_opts = opts
    end,
  }
end

local ok, err = pcall(require, 'config.mason')

assert(ok, err)
assert(mason_setup_called, 'config.mason must configure Mason')
assert(mason_lspconfig_opts, 'config.mason must configure mason-lspconfig')

local installed = {}
for _, name in ipairs(mason_lspconfig_opts.ensure_installed or {}) do
  installed[name] = true
end
for _, name in ipairs({ 'lua_ls', 'ts_ls', 'eslint', 'angularls', 'gopls', 'prismals' }) do
  assert(installed[name], ('ensure_installed must include %s'):format(name))
end

local enable = mason_lspconfig_opts.automatic_enable
assert(type(enable) == 'table', 'automatic_enable must be configured')
assert(vim.tbl_contains(enable.exclude or {}, 'copilot'), 'copilot LSP must be excluded (copilot.vim handles it)')

package.preload['mason'] = nil
package.preload['mason-lspconfig'] = nil
package.loaded['mason'] = nil
package.loaded['mason-lspconfig'] = nil
package.loaded['config.mason'] = nil
