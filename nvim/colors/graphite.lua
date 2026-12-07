vim.cmd.highlight("clear")
vim.g.colors_name = "graphite"

local background = "#101112"
local surface = "#1C1E20"
local selection = "#394447"
local foreground = "#E0E1DE"
local muted = "#8A8F91"
local accent = "#8DCAC2"
local red = "#E89E9A"
local green = "#AEC69A"
local amber = "#E1BE81"
local blue = "#A4B5CF"
local violet = "#C7AED1"

local highlights = {
  Normal = { fg = foreground, bg = background },
  NormalFloat = { fg = foreground, bg = surface },
  FloatBorder = { fg = muted, bg = surface },
  LineNr = { fg = muted },
  CursorLine = { bg = surface },
  CursorLineNr = { fg = accent, bold = true },
  WinSeparator = { fg = muted },
  StatusLine = { fg = foreground, bg = selection },
  StatusLineNC = { fg = muted, bg = surface },
  Visual = { fg = foreground, bg = selection },
  Search = { fg = background, bg = amber },
  CurSearch = { fg = background, bg = accent },
  Pmenu = { fg = foreground, bg = surface },
  PmenuSel = { fg = foreground, bg = selection, bold = true },
  DiffAdd = { bg = "#263529" },
  DiffChange = { bg = "#242C35" },
  DiffDelete = { fg = red, bg = "#3B292C" },
  DiffText = { bg = "#334654", bold = true },
  DiffTextAdd = { bg = "#36503D", bold = true },
  MatchParen = { fg = accent, bg = selection, bold = true },
  Comment = { fg = muted, italic = true },
  Constant = { fg = amber },
  String = { fg = green },
  Identifier = { fg = foreground },
  Function = { fg = accent },
  Statement = { fg = violet },
  PreProc = { fg = violet },
  Type = { fg = blue },
  Special = { fg = accent },
  Delimiter = { fg = muted },
  ErrorMsg = { fg = red },
  WarningMsg = { fg = amber },
  Directory = { fg = accent },
  DiagnosticError = { fg = red },
  DiagnosticWarn = { fg = amber },
  DiagnosticInfo = { fg = blue },
  DiagnosticHint = { fg = accent },
  DiagnosticOk = { fg = green },
  DiagnosticUnderlineError = { undercurl = true, sp = red },
  DiagnosticUnderlineWarn = { undercurl = true, sp = amber },
  DiagnosticUnderlineInfo = { undercurl = true, sp = blue },
  DiagnosticUnderlineHint = { undercurl = true, sp = accent },
  DiagnosticUnderlineOk = { undercurl = true, sp = green },
}

for group, attributes in pairs(highlights) do
  vim.api.nvim_set_hl(0, group, attributes)
end
