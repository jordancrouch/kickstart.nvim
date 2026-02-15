vim.cmd.hi 'clear'

if vim.fn.exists 'syntax_on' then
  vim.cmd.syntax 'reset'
end

vim.o.termguicolors = true
vim.g.colors_name = 'osaka-jade'

local c = {
  bg = '#111c18',
  bg_alt = '#11221C',
  bg_soft = '#23372B',
  bg_visual = '#214237',
  fg = '#C1C497',
  fg_soft = '#D7C995',
  comment = '#53685B',
  line = '#32473B',
  red = '#FF5345',
  orange = '#E67D64',
  yellow = '#E5C736',
  jade = '#549E6A',
  jade_bright = '#63B07A',
  cyan = '#75BBB3',
  cyan_bright = '#8CD3CB',
  magenta = '#D2689C',
  teal = '#2DD5B7',
}

local function h(group, opts)
  vim.api.nvim_set_hl(0, group, opts)
end

-- Core UI
h('Normal', { fg = c.fg, bg = c.bg })
h('NormalNC', { fg = c.fg, bg = c.bg })
h('NormalFloat', { fg = c.fg, bg = c.bg_alt })
h('FloatBorder', { fg = c.line, bg = c.bg_alt })
h('SignColumn', { fg = c.fg, bg = c.bg })
h('LineNr', { fg = c.comment, bg = c.bg })
h('CursorLineNr', { fg = c.yellow, bg = c.bg, bold = true })
h('CursorLine', { bg = c.bg_soft })
h('ColorColumn', { bg = c.bg_soft })
h('VertSplit', { fg = c.line, bg = c.bg })
h('WinSeparator', { fg = c.line, bg = c.bg })
h('StatusLine', { fg = c.fg_soft, bg = c.bg_soft })
h('StatusLineNC', { fg = c.comment, bg = c.bg_soft })
h('Pmenu', { fg = c.fg, bg = c.bg_soft })
h('PmenuSel', { fg = c.bg, bg = c.jade_bright, bold = true })
h('PmenuSbar', { bg = c.bg_alt })
h('PmenuThumb', { bg = c.comment })
h('Visual', { bg = c.bg_visual })
h('Search', { fg = c.bg, bg = c.yellow, bold = true })
h('IncSearch', { fg = c.bg, bg = c.orange, bold = true })
h('CurSearch', { fg = c.bg, bg = c.orange, bold = true })
h('MatchParen', { fg = c.cyan_bright, bg = c.bg_soft, bold = true })
h('Folded', { fg = c.comment, bg = c.bg_alt })
h('FoldColumn', { fg = c.comment, bg = c.bg })
h('NonText', { fg = c.line })
h('Whitespace', { fg = c.line })
h('SpecialKey', { fg = c.comment })

-- Syntax
h('Comment', { fg = c.comment, italic = true })
h('Constant', { fg = c.cyan })
h('String', { fg = c.jade_bright })
h('Character', { fg = c.jade_bright })
h('Number', { fg = c.orange })
h('Boolean', { fg = c.orange })
h('Float', { fg = c.orange })
h('Identifier', { fg = c.fg_soft })
h('Function', { fg = c.cyan_bright })
h('Statement', { fg = c.magenta })
h('Conditional', { fg = c.magenta })
h('Repeat', { fg = c.magenta })
h('Operator', { fg = c.teal })
h('Keyword', { fg = c.magenta })
h('Exception', { fg = c.red })
h('PreProc', { fg = c.yellow })
h('Type', { fg = c.cyan })
h('StorageClass', { fg = c.cyan })
h('Structure', { fg = c.cyan })
h('Typedef', { fg = c.cyan })
h('Special', { fg = c.teal })
h('Delimiter', { fg = c.fg_soft })
h('Underlined', { fg = c.cyan_bright, underline = true })
h('Todo', { fg = c.bg, bg = c.yellow, bold = true })
h('Error', { fg = c.red, bg = c.bg_alt, bold = true })
h('ErrorMsg', { fg = c.red, bold = true })
h('WarningMsg', { fg = c.yellow, bold = true })

-- Diagnostics
h('DiagnosticError', { fg = c.red })
h('DiagnosticWarn', { fg = c.yellow })
h('DiagnosticInfo', { fg = c.cyan })
h('DiagnosticHint', { fg = c.jade })
h('DiagnosticOk', { fg = c.jade_bright })
h('DiagnosticUnderlineError', { sp = c.red, undercurl = true })
h('DiagnosticUnderlineWarn', { sp = c.yellow, undercurl = true })
h('DiagnosticUnderlineInfo', { sp = c.cyan, undercurl = true })
h('DiagnosticUnderlineHint', { sp = c.jade, undercurl = true })

-- Diff and git
h('DiffAdd', { fg = c.jade_bright, bg = c.bg_soft })
h('DiffChange', { fg = c.cyan, bg = c.bg_soft })
h('DiffDelete', { fg = c.red, bg = c.bg_soft })
h('DiffText', { fg = c.yellow, bg = c.bg_soft, bold = true })
h('Added', { fg = c.jade_bright })
h('Changed', { fg = c.cyan })
h('Removed', { fg = c.red })

-- Treesitter
h('@comment', { link = 'Comment' })
h('@punctuation', { fg = c.fg_soft })
h('@string', { link = 'String' })
h('@string.escape', { fg = c.teal })
h('@number', { link = 'Number' })
h('@boolean', { link = 'Boolean' })
h('@constant', { link = 'Constant' })
h('@constant.builtin', { fg = c.orange })
h('@function', { link = 'Function' })
h('@function.builtin', { fg = c.cyan })
h('@method', { fg = c.cyan_bright })
h('@parameter', { fg = c.fg_soft })
h('@keyword', { link = 'Keyword' })
h('@keyword.return', { fg = c.magenta, italic = true })
h('@type', { link = 'Type' })
h('@property', { fg = c.fg })
h('@variable', { fg = c.fg })
h('@variable.builtin', { fg = c.orange, italic = true })
h('@tag', { fg = c.yellow })
h('@tag.attribute', { fg = c.cyan })

-- Common plugin groups
h('TelescopeNormal', { fg = c.fg, bg = c.bg_alt })
h('TelescopeBorder', { fg = c.line, bg = c.bg_alt })
h('TelescopeSelection', { fg = c.fg_soft, bg = c.bg_visual })
h('TelescopeMatching', { fg = c.yellow, bold = true })
h('BlinkCmpMenu', { fg = c.fg, bg = c.bg_soft })
h('BlinkCmpMenuSelection', { fg = c.bg, bg = c.jade_bright, bold = true })
h('MiniStatuslineModeNormal', { fg = c.bg, bg = c.cyan, bold = true })
h('MiniStatuslineModeInsert', { fg = c.bg, bg = c.jade_bright, bold = true })
h('MiniStatuslineModeVisual', { fg = c.bg, bg = c.yellow, bold = true })
h('MiniStatuslineModeReplace', { fg = c.bg, bg = c.red, bold = true })

