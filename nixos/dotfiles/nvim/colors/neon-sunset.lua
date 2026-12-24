-- neon-sunset · 80s cyberpunk colorscheme for Neovim
-- Warm neon tones: sunset orange, neon pink, amber, warm red, orchid.
-- No deep blues or purples.

vim.cmd("highlight clear")
if vim.fn.exists("syntax_on") == 1 then
    vim.cmd("syntax reset")
end
vim.o.background = "dark"
vim.g.colors_name = "neon-sunset"

local p = {
  -- Base (deep warm near-black)
  bg       = "#0d0a09",
  bg_soft  = "#17100f",
  bg1      = "#2a1b18",
  bg2      = "#3a2824",
  bg3      = "#5a4038",
  fg       = "#f4e8d9",
  fg0      = "#fff0e6",
  fg_soft  = "#e8d8c8",
  fg2      = "#d8c4b0",
  fg3      = "#b8a090",
  fg_dim   = "#8c6e64",

  -- Neon accents (warm)
  accent     = "#ff6b35", -- sunset orange
  accent2    = "#ff4d94", -- neon pink
  accent_dim = "#b34a26",
  amber      = "#ffb300",
  warm_red   = "#ff5252",
  orchid     = "#e08cff",
  coral      = "#ff9aa2",

  -- Syntax
  comment    = "#8c6e64",
  string     = "#ffb300",
  keyword    = "#ff5252",
  function_  = "#ff6b35",
  type       = "#e08cff",
  constant   = "#f0c864",
  variable   = "#f4e8d9",
  operator   = "#ff4d94",
  builtin    = "#e8b84c",
  tag        = "#ff5252",
  attribute  = "#ff6b35",

  -- UI
  border     = "#2a1b18",
  line_nr    = "#5a4038",
}

local function hl(group, opts)
  vim.api.nvim_set_hl(0, group, opts)
end

-- Editor / UI
hl("Normal",       { fg = p.fg,      bg = p.bg })
hl("NormalNC",     { fg = p.fg,      bg = p.bg })
hl("NormalFloat",  { fg = p.fg,      bg = p.bg_soft })
hl("NormalSB",     { fg = p.fg,      bg = p.bg })
hl("FloatBorder",  { fg = p.border,  bg = p.bg_soft })
hl("FloatTitle",   { fg = p.accent,  bg = p.bg_soft, bold = true })
hl("CursorLine",   { bg = p.bg1 })
hl("CursorColumn", { bg = p.bg1 })
hl("ColorColumn",  { bg = p.bg1 })
hl("LineNr",       { fg = p.line_nr })
hl("CursorLineNr", { fg = p.accent, bold = true })
hl("SignColumn",   { bg = p.bg })
hl("Folded",       { fg = p.fg_dim, bg = p.bg2 })
hl("Visual",       { bg = p.accent, fg = p.bg })
hl("Search",       { fg = p.bg, bg = p.amber })
hl("IncSearch",    { fg = p.bg, bg = p.accent2, bold = true })
hl("MatchParen",   { fg = p.fg0, bg = p.accent_dim, bold = true })
hl("WinSeparator", { fg = p.border })
hl("VertSplit",    { fg = p.border })
hl("StatusLine",   { fg = p.fg, bg = p.bg1 })
hl("StatusLineNC", { fg = p.fg3, bg = p.bg })
hl("TabLine",      { fg = p.fg3, bg = p.bg })
hl("TabLineFill",  { bg = p.bg })
hl("TabLineSel",   { fg = p.fg0, bg = p.bg1, bold = true })
hl("WinBar",       { fg = p.fg2, bg = p.bg })
hl("WinBarNC",     { fg = p.fg3, bg = p.bg })

-- Popup / completion
hl("Pmenu",      { fg = p.fg, bg = p.bg1 })
hl("PmenuSel",   { fg = p.bg, bg = p.accent })
hl("PmenuSbar",  { bg = p.bg2 })
hl("PmenuThumb", { bg = p.bg3 })

-- Messages
hl("ErrorMsg",  { fg = p.warm_red, bold = true })
hl("WarningMsg",{ fg = p.amber,    bold = true })
hl("ModeMsg",   { fg = p.fg0,      bold = true })
hl("MoreMsg",   { fg = p.function_ })
hl("Question",  { fg = p.amber })
hl("Title",     { fg = p.accent2,  bold = true })
hl("Directory", { fg = p.function_ })

-- Syntax (legacy groups)
hl("Comment",   { fg = p.comment, italic = true })
hl("String",    { fg = p.string })
hl("Constant",  { fg = p.constant })
hl("Identifier",{ fg = p.variable })
hl("Function",  { fg = p.function_ })
hl("Statement", { fg = p.keyword })
hl("Keyword",   { fg = p.keyword })
hl("PreProc",   { fg = p.function_ })
hl("Type",      { fg = p.type, bold = true })
hl("Special",   { fg = p.operator })
hl("Underlined",{ underline = true })
hl("Error",     { fg = p.warm_red, bold = true })
hl("Todo",      { fg = p.amber, bold = true })

-- Treesitter
hl("@comment",        { fg = p.comment, italic = true })
hl("@keyword",        { fg = p.keyword })
hl("@function",       { fg = p.function_ })
hl("@function.call",  { fg = p.function_ })
hl("@type",           { fg = p.type })
hl("@type.builtin",   { fg = p.type })
hl("@variable",       { fg = p.variable })
hl("@variable.builtin",{ fg = p.builtin })
hl("@constant",       { fg = p.constant })
hl("@string",         { fg = p.string })
hl("@string.escape",  { fg = p.accent2 })
hl("@operator",       { fg = p.operator })
hl("@punctuation.delimiter", { fg = p.fg })
hl("@punctuation.bracket",   { fg = p.fg })
hl("@markup.heading", { fg = p.accent2, bold = true })
hl("@markup.link",    { fg = p.function_, underline = true })
hl("@markup.link.url",{ fg = p.accent2, underline = true })
hl("@tag",            { fg = p.tag })
hl("@tag.attribute",  { fg = p.attribute })
hl("@diff.plus",      { fg = "#b8e986" })
hl("@diff.minus",     { fg = p.warm_red })

-- LSP diagnostics
hl("DiagnosticError",            { fg = p.warm_red })
hl("DiagnosticWarn",             { fg = p.amber })
hl("DiagnosticInfo",             { fg = p.function_ })
hl("DiagnosticHint",             { fg = p.accent2 })
hl("DiagnosticUnderlineError",   { undercurl = true, sp = p.warm_red })
hl("DiagnosticUnderlineWarn",    { undercurl = true, sp = p.amber })
hl("DiagnosticUnderlineInfo",    { undercurl = true, sp = p.function_ })
hl("DiagnosticUnderlineHint",    { undercurl = true, sp = p.accent2 })
hl("DiagnosticSignError",        { fg = p.warm_red })
hl("DiagnosticSignWarn",         { fg = p.amber })
hl("DiagnosticSignInfo",         { fg = p.function_ })
hl("DiagnosticSignHint",         { fg = p.accent2 })

-- Terminal colors
vim.g.terminal_color_0 = p.bg
vim.g.terminal_color_1 = p.warm_red
vim.g.terminal_color_2 = p.string
vim.g.terminal_color_3 = p.amber
vim.g.terminal_color_4 = p.accent2
vim.g.terminal_color_5 = p.orchid
vim.g.terminal_color_6 = p.coral
vim.g.terminal_color_7 = p.fg
vim.g.terminal_color_8 = p.bg1
vim.g.terminal_color_9 = p.warm_red
vim.g.terminal_color_10 = p.string
vim.g.terminal_color_11 = p.amber
vim.g.terminal_color_12 = p.accent2
vim.g.terminal_color_13 = p.orchid
vim.g.terminal_color_14 = p.coral
vim.g.terminal_color_15 = p.fg0
