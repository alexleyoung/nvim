vim.filetype.add({ extension = { odin = 'odin' } })

vim.api.nvim_create_autocmd('FileType', {
  pattern = 'odin',
  callback = function(args)
    -- Mason adds its executable shims to Neovim's PATH; OLS_EXE is not required.
    local server = vim.fn.exepath('ols')
    if server == '' then
      vim.notify('OLS not found in Neovim PATH. Check :Mason for ols.', vim.log.levels.WARN)
      return
    end

    vim.lsp.start({
      name = 'ols',
      cmd = { server },
      root_dir = vim.fs.root(args.buf, { 'ols.json', '.git' }) or vim.fn.getcwd(),
      capabilities = require('cmp_nvim_lsp').default_capabilities(),
    })
  end,
})