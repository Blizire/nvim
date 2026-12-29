local colors = {
  foreground = '#ebdbb2', -- Gruvbox fg1
  comment    = '#928374', -- Gruvbox gray
  keyword    = '#fabd2f', -- Gruvbox bright yellow
  string     = '#b8bb26', -- Gruvbox bright green
  number     = '#d3869b', -- Gruvbox bright purple
  func       = '#8ec07c', -- Gruvbox bright aqua
  type       = '#83a598', -- Gruvbox bright blue
  error      = '#fb4934', -- Gruvbox bright red
  selection  = '#3c3836', -- Gruvbox bg1
}

vim.opt.background = 'dark'

vim.api.nvim_set_hl(0, 'Normal', { fg = colors.foreground, bg = 'NONE' })
vim.api.nvim_set_hl(0, 'NormalFloat', { fg = colors.foreground, bg = 'NONE' })
vim.api.nvim_set_hl(0, 'NormalNC', { fg = colors.foreground, bg = 'NONE' })

vim.api.nvim_set_hl(0, 'Comment', { fg = colors.comment })
vim.api.nvim_set_hl(0, 'Constant', { fg = colors.number })
vim.api.nvim_set_hl(0, 'String', { fg = colors.string })
vim.api.nvim_set_hl(0, 'Character', { fg = colors.string })
vim.api.nvim_set_hl(0, 'Number', { fg = colors.number })
vim.api.nvim_set_hl(0, 'Boolean', { fg = colors.number })
vim.api.nvim_set_hl(0, 'Identifier', { fg = colors.foreground })
vim.api.nvim_set_hl(0, 'Function', { fg = colors.func })

vim.api.nvim_set_hl(0, 'Statement', { fg = colors.keyword })
vim.api.nvim_set_hl(0, 'Conditional', { fg = colors.keyword })
vim.api.nvim_set_hl(0, 'Repeat', { fg = colors.keyword })
vim.api.nvim_set_hl(0, 'Label', { fg = colors.keyword })
vim.api.nvim_set_hl(0, 'Operator', { fg = colors.keyword })
vim.api.nvim_set_hl(0, 'Keyword', { fg = colors.keyword })
vim.api.nvim_set_hl(0, 'PreProc', { fg = colors.keyword })
vim.api.nvim_set_hl(0, 'Type', { fg = colors.type })

vim.api.nvim_set_hl(0, 'Underlined', { fg = colors.foreground, underline = true })
vim.api.nvim_set_hl(0, 'Error', { fg = colors.error })
vim.api.nvim_set_hl(0, 'Todo', { fg = colors.error })

vim.api.nvim_set_hl(0, 'CursorLine', { bg = colors.selection })
vim.api.nvim_set_hl(0, 'CursorLineNr', { fg = colors.keyword })
vim.api.nvim_set_hl(0, 'LineNr', { fg = colors.comment })
vim.api.nvim_set_hl(0, 'Visual', { bg = colors.selection })
vim.api.nvim_set_hl(0, 'Search', { fg = colors.foreground, bg = colors.selection })
vim.api.nvim_set_hl(0, 'IncSearch', { fg = colors.foreground, bg = colors.selection })
vim.api.nvim_set_hl(0, 'MatchParen', { bg = colors.selection })

vim.api.nvim_set_hl(0, 'StatusLine', { fg = colors.foreground, bg = colors.selection })
vim.api.nvim_set_hl(0, 'StatusLineNC', { fg = colors.comment, bg = 'NONE' })
vim.api.nvim_set_hl(0, 'SignColumn', { bg = 'NONE' })
vim.api.nvim_set_hl(0, 'EndOfBuffer', { fg = colors.comment })
vim.api.nvim_set_hl(0, 'NonText', { fg = colors.comment })
vim.api.nvim_set_hl(0, 'Whitespace', { fg = colors.comment })
