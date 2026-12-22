local theme_dir = vim.fn.expand '~/.local/state/omarchy/current/theme'
local generated = dofile(theme_dir .. '/neovim.lua')
local colors = generated[1].opts.colors

local mode = vim.fn.matchlist(table.concat(vim.fn.readfile(theme_dir .. '/colors.toml'), '\n'),
  [[\m^mode\s*=\s*"\(dark\|light\)"\s*$]])[2]

vim.cmd 'highlight clear'
if vim.fn.exists 'syntax_on' == 1 then
  vim.cmd 'syntax reset'
end
vim.o.background = mode or 'dark'
vim.o.termguicolors = true

local function set(group, spec)
  vim.api.nvim_set_hl(0, group, spec)
end

set('Normal', { fg = colors.fg, bg = 'NONE' })
set('NormalNC', { fg = colors.fg, bg = 'NONE' })
set('NormalFloat', { fg = colors.fg, bg = colors.lighter_bg })
set('FloatBorder', { fg = colors.accent, bg = colors.lighter_bg })
set('Cursor', { fg = colors.bg, bg = colors.cursor })
set('CursorLine', { bg = colors.selection })
set('CursorLineNr', { fg = colors.accent, bold = true })
set('LineNr', { fg = colors.dark_fg, bg = 'NONE' })
set('SignColumn', { bg = 'NONE' })
set('Visual', { bg = colors.selection })
set('Search', { fg = colors.bg, bg = colors.yellow })
set('IncSearch', { fg = colors.bg, bg = colors.orange })
set('Pmenu', { fg = colors.fg, bg = colors.lighter_bg })
set('PmenuSel', { fg = colors.bright_fg, bg = colors.selection, bold = true })
set('StatusLine', { fg = colors.fg, bg = colors.lighter_bg })
set('StatusLineNC', { fg = colors.muted, bg = colors.bg })
set('TabLine', { fg = colors.dark_fg, bg = colors.bg })
set('TabLineSel', { fg = colors.accent, bg = colors.lighter_bg, bold = true })
set('Comment', { fg = colors.muted, italic = true })
set('Constant', { fg = colors.orange })
set('String', { fg = colors.green })
set('Character', { fg = colors.green })
set('Number', { fg = colors.orange })
set('Boolean', { fg = colors.orange })
set('Identifier', { fg = colors.fg })
set('Function', { fg = colors.blue })
set('Statement', { fg = colors.magenta })
set('Keyword', { fg = colors.magenta, italic = true })
set('Operator', { fg = colors.cyan })
set('PreProc', { fg = colors.magenta })
set('Type', { fg = colors.yellow })
set('Special', { fg = colors.orange })
set('Error', { fg = colors.red })
set('DiagnosticError', { fg = colors.red })
set('DiagnosticWarn', { fg = colors.yellow })
set('DiagnosticInfo', { fg = colors.blue })
set('DiagnosticHint', { fg = colors.cyan })
set('DiffAdd', { fg = colors.green, bg = 'NONE' })
set('DiffChange', { fg = colors.yellow, bg = 'NONE' })
set('DiffDelete', { fg = colors.red, bg = 'NONE' })
set('DiffText', { fg = colors.bright_fg, bg = colors.selection })

vim.g.colors_name = 'omarchy'
