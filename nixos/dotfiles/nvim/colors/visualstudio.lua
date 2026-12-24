-- Visual Studio 2022 Dark IDE Colorscheme (Optimized for C & Odin)
-- Drop this file into ~/.config/nvim/colors/visualstudio.lua
-- Enable it with: vim.cmd.colorscheme("visualstudio")

vim.cmd("hi clear")
if vim.fn.exists("syntax_on") then
  vim.cmd("syntax reset")
end

vim.g.colors_name = "visualstudio"

-- Exact Visual Studio 2022 Dark IDE Hex Palette
local palette = {
  bg = "#1E1E1E", -- IDE Text Editor Background
  fg = "#D4D4D4", -- Standard Text / Variables / Struct Fields
  keyword = "#569CD6", -- Flow control, keywords like proc, return, if (Bright Blue)
  type = "#4EC9B0", -- Structs, Types, typedefs, distinct types (Teal)
  method = "#DCDCAA", -- Procedures, Functions (Soft Gold)
  string = "#D69D85", -- Strings & Characters (Reddish/Salmon)
  number = "#B5CEA8", -- Numeric values (Pale Green)
  comment = "#57A64A", -- Comments (Classic VS Green)
  preproc = "#BD63C5", -- Odin Directives / C Preprocessor macros (VS Magenta/Purple)
  directive = "#9B9B9B", -- Secondary directives / attributes (Gray)

  -- UI Elements
  line_nr = "#2B91AF", -- Line Numbers
  cursor_ln = "#0F0F0F", -- Current Line highlight background
  visual = "#264F78", -- Active Selection background
  search = "#613310", -- Search Match background
  pmenu_bg = "#252526", -- Popup Menu background
  pmenu_sel = "#3E3E40", -- Popup Menu selected background
  border = "#3F3F46", -- Window borders
  error = "#FF4444", -- Error indicators
  warning = "#E9A825", -- Warning indicators
}

local groups = {
  -- Editor Base Colors
  Normal = { fg = palette.fg, bg = palette.bg },
  NormalFloat = { fg = palette.fg, bg = palette.pmenu_bg },
  ColorColumn = { bg = palette.pmenu_sel },
  CursorLine = { bg = palette.cursor_ln },
  CursorColumn = { bg = palette.cursor_ln },
  LineNr = { fg = palette.line_nr },
  CursorLineNr = { fg = palette.keyword, bold = true },

  -- Selection & Searching
  Visual = { bg = palette.visual },
  Search = { bg = palette.search },
  IncSearch = { fg = palette.bg, bg = palette.string },

  -- Windows & Splits
  VertSplit = { fg = palette.border, bg = palette.bg },
  WinSeparator = { fg = palette.border },

  -- Standard Vim Syntax fallback
  Comment = { fg = palette.comment },
  Constant = { fg = palette.fg },
  String = { fg = palette.string },
  Character = { fg = palette.string },
  Number = { fg = palette.number },
  Boolean = { fg = palette.keyword },
  Float = { fg = palette.number },

  Identifier = { fg = palette.fg },
  Function = { fg = palette.method },
  Statement = { fg = palette.keyword },
  Conditional = { fg = palette.keyword },
  Repeat = { fg = palette.keyword },
  Label = { fg = palette.keyword },
  Operator = { fg = palette.fg },
  Keyword = { fg = palette.keyword },
  Exception = { fg = palette.keyword },

  PreProc = { fg = palette.preproc },
  Include = { fg = palette.preproc },
  Define = { fg = palette.preproc },
  Macro = { fg = palette.preproc },
  PreCondit = { fg = palette.preproc },

  Type = { fg = palette.type },
  StorageClass = { fg = palette.keyword },
  Structure = { fg = palette.type },
  Typedef = { fg = palette.type },

  Special = { fg = palette.keyword },
  SpecialChar = { fg = palette.string },
  Delimiter = { fg = palette.fg },
  Debug = { fg = palette.error },

  Underlined = { underline = true },
  Bold = { bold = true },
  Italic = { italic = true },
  Ignore = { fg = palette.bg },
  Error = { fg = palette.error, bold = true },
  Todo = { fg = palette.comment, bold = true },

  -- Auto-completion Popup Menu (Pmenu)
  Pmenu = { bg = palette.pmenu_bg, fg = palette.fg },
  PmenuSel = { bg = palette.pmenu_sel, fg = palette.fg },
  PmenuSbar = { bg = palette.pmenu_bg },
  PmenuThumb = { bg = palette.border },

  -- Diagnostics
  DiagnosticError = { fg = palette.error },
  DiagnosticWarn = { fg = palette.warning },
  DiagnosticInfo = { fg = palette.keyword },
  DiagnosticHint = { fg = palette.comment },

  -- Treesitter Core Mappings
  ["@keyword"] = { fg = palette.keyword },
  ["@keyword.function"] = { fg = palette.keyword }, -- maps 'proc' keyword in Odin
  ["@keyword.return"] = { fg = palette.keyword },
  ["@conditional"] = { fg = palette.keyword },
  ["@repeat"] = { fg = palette.keyword },

  ["@type"] = { fg = palette.type },
  ["@type.builtin"] = { fg = palette.type },
  ["@type.definition"] = { fg = palette.type },
  ["@type.qualifier"] = { fg = palette.keyword }, -- const, restrict, volatile

  ["@function"] = { fg = palette.method },
  ["@function.builtin"] = { fg = palette.method },
  ["@function.method"] = { fg = palette.method },
  ["@method"] = { fg = palette.method },
  ["@call"] = { fg = palette.method },

  ["@variable"] = { fg = palette.fg },
  ["@variable.builtin"] = { fg = palette.keyword },
  ["@parameter"] = { fg = palette.fg },
  ["@field"] = { fg = palette.fg }, -- Struct members
  ["@property"] = { fg = palette.fg },

  ["@string"] = { fg = palette.string },
  ["@number"] = { fg = palette.number },
  ["@boolean"] = { fg = palette.keyword },
  ["@comment"] = { fg = palette.comment },
  ["@operator"] = { fg = palette.fg },

  -- Language Specific Adaptations

  -- C Language Treesitter Overrides
  ["@preproc.c"] = { fg = palette.preproc }, -- C `#define`, `#include` (VS Magenta)
  ["@define.c"] = { fg = palette.preproc },
  ["@macro.c"] = { fg = palette.preproc },
  ["@storageclass.c"] = { fg = palette.keyword }, -- `static`, `extern`

  -- Odin Language Treesitter Overrides
  ["@keyword.directive.odin"] = { fg = palette.preproc }, -- Odin compiler directives like `#load`, `#run`
  ["@keyword.attribute.odin"] = { fg = palette.directive }, -- Attributes like `@private`
  ["@constant.odin"] = { fg = palette.keyword }, -- Odin build constants / enums
}

for group, val in pairs(groups) do
  vim.api.nvim_set_hl(0, group, val)
end
