-- tokyo-night-dark · Neovim colorscheme
-- Tokyo Night "night" with a darker background for more contrast.
-- Minimal adjustment: bg #1a1b26 -> #131420, palette otherwise unchanged.

vim.cmd("highlight clear")
if vim.fn.exists("syntax_on") == 1 then
    vim.cmd("syntax reset")
end
vim.o.background = "dark"
vim.g.colors_name = "tokyo-night-dark"

local c = {
  bg       = "#131420",   -- darker than stock tokyonight night (#1a1b26)
  bg_dark  = "#0f1019",
  bg_high  = "#292e42",
  fg       = "#c0caf5",
  fg_dark  = "#a9b1d6",
  comment  = "#565f89",
  dark3    = "#545c7e",
  blue     = "#7aa2f7",
  cyan     = "#89ddff",
  green    = "#9ece6a",
  magenta  = "#bb9af7",
  orange   = "#ff9e64",
  red      = "#f7768e",
  yellow   = "#e0af68",
  purple   = "#9d7cd8",
  teal     = "#7dcfff",
  black4   = "#414868",
}

local function hl(group, opts)
  vim.api.nvim_set_hl(0, group, opts)
end

-- Editor / UI
hl("Normal",       { fg = c.fg,      bg = c.bg })
hl("NormalNC",     { fg = c.fg,      bg = c.bg })
hl("NormalFloat",  { fg = c.fg,      bg = c.bg_dark })
hl("FloatBorder",  { fg = c.dark3,   bg = c.bg_dark })
hl("CursorLine",   { bg = c.bg_high })
hl("CursorColumn", { bg = c.bg_high })
hl("ColorColumn",  { bg = c.bg_high })
hl("LineNr",       { fg = c.dark3 })
hl("CursorLineNr", { fg = c.blue,   bold = true })
hl("SignColumn",   { bg = c.bg })
hl("Folded",       { fg = c.comment, bg = c.bg_high })
hl("Visual",       { bg = c.blue,   fg = c.bg })
hl("Search",       { fg = c.bg,    bg = c.yellow })
hl("IncSearch",    { fg = c.bg,    bg = c.orange, bold = true })
hl("MatchParen",   { fg = c.fg,    bg = c.dark3, bold = true })
hl("WinSeparator", { fg = c.black4 })
hl("VertSplit",    { fg = c.black4 })
hl("StatusLine",   { fg = c.fg,     bg = c.bg_high })
hl("StatusLineNC", { fg = c.fg_dark, bg = c.bg })
hl("TabLine",      { fg = c.fg_dark, bg = c.bg })
hl("TabLineFill",  { bg = c.bg })
hl("TabLineSel",   { fg = c.fg,     bg = c.bg_high, bold = true })
hl("WinBar",       { fg = c.fg_dark, bg = c.bg })
hl("WinBarNC",     { fg = c.dark3,   bg = c.bg })

-- Popup / completion
hl("Pmenu",      { fg = c.fg, bg = c.bg_high })
hl("PmenuSel",   { fg = c.bg, bg = c.blue })
hl("PmenuSbar",  { bg = c.black4 })
hl("PmenuThumb", { bg = c.dark3 })

-- Messages
hl("ErrorMsg",  { fg = c.red,    bold = true })
hl("WarningMsg",{ fg = c.yellow, bold = true })
hl("ModeMsg",   { fg = c.fg,     bold = true })
hl("MoreMsg",   { fg = c.green })
hl("Question",  { fg = c.orange })
hl("Title",     { fg = c.magenta, bold = true })
hl("Directory", { fg = c.blue })

-- Syntax
hl("Comment",   { fg = c.comment, italic = true })
hl("String",    { fg = c.green })
hl("Constant",  { fg = c.orange })
hl("Identifier",{ fg = c.fg })
hl("Function",  { fg = c.blue })
hl("Statement", { fg = c.magenta })
hl("Keyword",   { fg = c.magenta })
hl("PreProc",   { fg = c.magenta })
hl("Type",      { fg = c.cyan, bold = true })
hl("Special",   { fg = c.yellow })
hl("Underlined",{ underline = true })
hl("Error",     { fg = c.red,    bold = true })
hl("Todo",      { fg = c.yellow, bold = true })

-- Treesitter
hl("@comment",        { fg = c.comment, italic = true })
hl("@keyword",        { fg = c.magenta })
hl("@function",       { fg = c.blue })
hl("@function.call",  { fg = c.blue })
hl("@type",           { fg = c.cyan })
hl("@type.builtin",   { fg = c.cyan })
hl("@variable",       { fg = c.fg })
hl("@variable.builtin",{ fg = c.orange })
hl("@constant",       { fg = c.orange })
hl("@string",         { fg = c.green })
hl("@string.escape",  { fg = c.orange })
hl("@operator",       { fg = c.yellow })
hl("@punctuation.delimiter", { fg = c.fg })
hl("@punctuation.bracket",   { fg = c.fg })
hl("@markup.heading", { fg = c.magenta, bold = true })
hl("@markup.link",    { fg = c.blue, underline = true })
hl("@markup.link.url",{ fg = c.blue, underline = true })
hl("@tag",            { fg = c.magenta })
hl("@tag.attribute",  { fg = c.cyan })
hl("@diff.plus",      { fg = c.green })
hl("@diff.minus",     { fg = c.red })

-- LSP diagnostics
hl("DiagnosticError",            { fg = c.red })
hl("DiagnosticWarn",             { fg = c.yellow })
hl("DiagnosticInfo",             { fg = c.blue })
hl("DiagnosticHint",             { fg = c.cyan })
hl("DiagnosticUnderlineError",   { undercurl = true, sp = c.red })
hl("DiagnosticUnderlineWarn",    { undercurl = true, sp = c.yellow })
hl("DiagnosticUnderlineInfo",    { undercurl = true, sp = c.blue })
hl("DiagnosticUnderlineHint",    { undercurl = true, sp = c.cyan })
hl("DiagnosticSignError",        { fg = c.red })
hl("DiagnosticSignWarn",         { fg = c.yellow })
hl("DiagnosticSignInfo",         { fg = c.blue })
hl("DiagnosticSignHint",         { fg = c.cyan })

-- Terminal colors
vim.g.terminal_color_0 = c.bg
vim.g.terminal_color_1 = c.red
vim.g.terminal_color_2 = c.green
vim.g.terminal_color_3 = c.yellow
vim.g.terminal_color_4 = c.blue
vim.g.terminal_color_5 = c.magenta
vim.g.terminal_color_6 = c.cyan
vim.g.terminal_color_7 = c.fg
vim.g.terminal_color_8 = c.black4
vim.g.terminal_color_9 = c.red
vim.g.terminal_color_10 = c.green
vim.g.terminal_color_11 = c.yellow
vim.g.terminal_color_12 = c.blue
vim.g.terminal_color_13 = c.magenta
vim.g.terminal_color_14 = c.cyan
vim.g.terminal_color_15 = c.fg
