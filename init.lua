require 'options'
require 'cmds'
require 'keymaps'
require 'lazyvim'

require 'odin'

-- Omarchy's theme-set hook uses this private runtime socket to refresh this
-- Neovim instance after the generated palette changes.
if vim.fn.has 'unix' == 1 and vim.env.XDG_RUNTIME_DIR then
  local socket = ('%s/nvim-theme-%d.sock'):format(vim.env.XDG_RUNTIME_DIR, vim.fn.getpid())
  pcall(vim.fn.serverstart, socket)
end
