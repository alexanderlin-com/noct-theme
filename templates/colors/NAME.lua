-- =========================================================
--  {{theme.label}} — a cyber pastel colorscheme for Neovim
--  Generated from templates/colors/NAME.lua. Do not edit.
-- =========================================================

vim.cmd("highlight clear")
if vim.fn.exists("syntax_on") then vim.cmd("syntax reset") end
vim.o.background = "{{theme.type}}"
vim.g.colors_name = "{{theme.name}}"
vim.o.termguicolors = true

local c = {
  -- base
  none        = "NONE",
  bg          = "{{theme.nvim_background}}",
  bg_solid    = "{{void}}",       -- used for floats/popups
  bg_subtle   = "{{surface}}",
  bg_highlight= "{{indigo}}",
  fg          = "{{text}}",
  fg_dim      = "{{dim}}",
  fg_muted    = "{{muted}}",
  fg_ghost    = "{{ghost}}",

  -- accents
  cyan        = "{{cyan}}",
  lavender    = "{{lavender}}",
  periwinkle  = "{{periwinkle}}",
  aqua        = "{{aqua}}",
  mint        = "{{mint}}",
  peach       = "{{peach}}",
  pink        = "{{pink}}",
  gold        = "{{gold}}",
  orange      = "{{orange}}",

  -- diagnostics
  error       = "{{pink}}",
  warn        = "{{peach}}",
  info        = "{{cyan}}",
  hint        = "{{periwinkle}}",

  -- git
  added       = "{{mint}}",
  modified    = "{{cyan}}",
  deleted     = "{{pink}}",
}

local function hi(group, opts)
  vim.api.nvim_set_hl(0, group, opts)
end

-- =========================================================
--  Core
-- =========================================================
hi("Normal",          { fg = c.fg,       bg = c.bg })
hi("NormalNC",        { fg = c.fg_dim,   bg = c.bg })
hi("NormalFloat",     { fg = c.fg,       bg = c.bg_solid })
hi("FloatBorder",     { fg = c.periwinkle,     bg = c.bg_solid })
hi("FloatTitle",      { fg = c.periwinkle,     bg = c.bg_solid, bold = true })

-- =========================================================
--  Syntax
-- =========================================================
hi("Comment",         { fg = c.fg_ghost, italic = true })
hi("Constant",        { fg = c.peach })
hi("String",          { fg = c.mint })
hi("Character",       { fg = c.mint })
hi("Number",          { fg = c.orange })
hi("Float",           { fg = c.orange })
hi("Boolean",         { fg = c.pink })

hi("Identifier",      { fg = c.fg })
hi("Function",        { fg = c.cyan })

hi("Statement",       { fg = c.aqua })
hi("Keyword",         { fg = c.aqua,     italic = true })
hi("Conditional",     { fg = c.aqua,     italic = true })
hi("Repeat",          { fg = c.aqua,     italic = true })
hi("Label",           { fg = c.aqua })
hi("Operator",        { fg = c.aqua })
hi("Exception",       { fg = c.pink })

hi("PreProc",         { fg = c.lavender })
hi("Include",         { fg = c.lavender })
hi("Define",          { fg = c.lavender })
hi("Macro",           { fg = c.lavender })

hi("Type",            { fg = c.gold })
hi("StorageClass",    { fg = c.lavender })
hi("Structure",       { fg = c.gold })
hi("Typedef",         { fg = c.gold })

hi("Special",         { fg = c.periwinkle })
hi("SpecialChar",     { fg = c.periwinkle })
hi("Delimiter",       { fg = c.aqua })
hi("SpecialComment",  { fg = c.fg_ghost, italic = true })

hi("Underlined",      { underline = true })
hi("Ignore",          { fg = c.fg_ghost })
hi("Error",           { fg = c.error })
hi("Todo",            { fg = c.bg_solid, bg = c.periwinkle, bold = true })

-- =========================================================
--  UI
-- =========================================================
hi("ColorColumn",     { bg = c.bg_highlight })
hi("Conceal",         { fg = c.fg_ghost })
hi("Cursor",          { fg = c.bg_solid,  bg = c.lavender })
hi("CursorIM",        { fg = c.bg_solid,  bg = c.lavender })
hi("CursorColumn",    { bg = c.bg_highlight })
hi("CursorLine",      { bg = "{{raised}}" })
hi("CursorLineNr",    { fg = c.fg_ghost,  bold = true })
hi("LineNr",          { fg = "{{line}}" })
hi("SignColumn",      { fg = c.fg_ghost,  bg = c.bg })
hi("FoldColumn",      { fg = c.fg_ghost,  bg = c.bg })
hi("Folded",          { fg = c.fg_ghost,  bg = c.bg_highlight, italic = true })

hi("MatchParen",      { fg = c.lavender,  bold = true, underline = true })

hi("Visual",          { bg = "{{selection}}" })
hi("VisualNOS",       { bg = "{{selection_dim}}" })

hi("Search",          { fg = c.bg_solid,  bg = c.periwinkle })
hi("IncSearch",       { fg = c.bg_solid,  bg = c.lavender })
hi("CurSearch",       { fg = c.bg_solid,  bg = c.lavender })
hi("Substitute",      { fg = c.bg_solid,  bg = c.pink })

hi("StatusLine",      { fg = c.fg_muted,  bg = c.bg_solid })
hi("StatusLineNC",    { fg = c.fg_ghost,  bg = c.bg_solid })
hi("WinSeparator",    { fg = "{{line}}" })
hi("VertSplit",       { fg = "{{line}}" })

hi("TabLine",         { fg = c.fg_muted,  bg = c.bg_solid })
hi("TabLineSel",      { fg = c.fg,        bg = c.bg,      bold = true })
hi("TabLineFill",     { bg = c.bg_solid })

hi("Pmenu",           { fg = c.fg,        bg = c.bg_solid })
hi("PmenuSel",        { fg = c.periwinkle,      bg = "{{raised}}", bold = true })
hi("PmenuSbar",       { bg = c.bg_subtle })
hi("PmenuThumb",      { bg = c.periwinkle })

hi("WildMenu",        { fg = c.bg_solid,  bg = c.periwinkle })

hi("Directory",       { fg = c.cyan })
hi("Title",           { fg = c.periwinkle,      bold = true })

hi("NonText",         { fg = "{{line}}" })
hi("SpecialKey",      { fg = "{{line}}" })
hi("Whitespace",      { fg = "{{line}}" })
hi("EndOfBuffer",     { fg = "{{line}}" })

hi("Question",        { fg = c.periwinkle })
hi("MoreMsg",         { fg = c.periwinkle })
hi("ModeMsg",         { fg = c.fg,        bold = true })
hi("MsgArea",         { fg = c.fg_dim })
hi("WarningMsg",      { fg = c.warn })
hi("ErrorMsg",        { fg = c.error })

hi("SpellBad",        { undercurl = true, sp = c.error })
hi("SpellCap",        { undercurl = true, sp = c.warn })
hi("SpellRare",       { undercurl = true, sp = c.info })
hi("SpellLocal",      { undercurl = true, sp = c.hint })

-- =========================================================
--  Diagnostics
-- =========================================================
hi("DiagnosticError",           { fg = c.error })
hi("DiagnosticWarn",            { fg = c.warn })
hi("DiagnosticInfo",            { fg = c.info })
hi("DiagnosticHint",            { fg = c.hint })
hi("DiagnosticUnnecessary",     { fg = c.fg_ghost, italic = true })
hi("DiagnosticUnderlineError",  { undercurl = true, sp = c.error })
hi("DiagnosticUnderlineWarn",   { undercurl = true, sp = c.warn })
hi("DiagnosticUnderlineInfo",   { undercurl = true, sp = c.info })
hi("DiagnosticUnderlineHint",   { undercurl = true, sp = c.hint })
hi("DiagnosticVirtualTextError",{ fg = c.error,  italic = true })
hi("DiagnosticVirtualTextWarn", { fg = c.warn,   italic = true })
hi("DiagnosticVirtualTextInfo", { fg = c.info,   italic = true })
hi("DiagnosticVirtualTextHint", { fg = c.hint,   italic = true })

-- =========================================================
--  Git / Diff
-- =========================================================
hi("DiffAdd",         { fg = c.added,    bg = "{{diff_add}}" })
hi("DiffChange",      { fg = c.modified, bg = "{{diff_change}}" })
hi("DiffDelete",      { fg = c.deleted,  bg = "{{diff_delete}}" })
hi("DiffText",        { fg = c.fg,       bg = "{{diff_text}}" })

hi("GitSignsAdd",     { fg = c.added })
hi("GitSignsChange",  { fg = c.modified })
hi("GitSignsDelete",  { fg = c.deleted })

-- =========================================================
--  Treesitter
-- =========================================================
hi("@comment",                  { link = "Comment" })
hi("@comment.documentation",    { fg = c.fg_ghost, italic = true })

hi("@keyword",                  { fg = c.aqua,       italic = true })
hi("@keyword.function",         { fg = c.aqua,       italic = true })
hi("@keyword.operator",         { fg = c.aqua })
hi("@keyword.return",           { fg = c.aqua,       italic = true })
hi("@keyword.import",           { fg = c.lavender })
hi("@keyword.modifier",         { fg = c.lavender })

hi("@function",                 { fg = c.cyan })
hi("@function.builtin",         { fg = c.cyan, italic = true })
hi("@function.call",            { fg = c.cyan })
hi("@function.method",          { fg = c.pink })
hi("@function.method.call",     { fg = c.pink })
hi("@constructor",              { fg = c.gold })

hi("@string",                   { fg = c.mint })
hi("@string.escape",            { fg = c.fg })
hi("@string.special",           { fg = c.periwinkle })
hi("@string.regexp",            { fg = c.orange })

hi("@number",                   { fg = c.orange })
hi("@number.float",             { fg = c.orange })
hi("@boolean",                  { fg = c.pink })

hi("@type",                     { fg = c.gold })
hi("@type.builtin",             { fg = c.gold,       italic = true })
hi("@type.definition",          { fg = c.gold })

hi("@variable",                 { fg = c.fg })
hi("@variable.builtin",         { fg = c.pink,       italic = true })
hi("@variable.parameter",       { fg = c.fg,         italic = true })
hi("@variable.member",          { fg = c.pink })

hi("@constant",                 { fg = c.peach })
hi("@constant.builtin",         { fg = c.peach,      italic = true })
hi("@constant.macro",           { fg = c.lavender })

hi("@operator",                 { fg = c.aqua })
hi("@punctuation",              { fg = c.aqua })
hi("@punctuation.delimiter",    { fg = c.aqua })
hi("@punctuation.bracket",      { fg = c.aqua })
hi("@punctuation.special",      { fg = c.periwinkle })

hi("@namespace",                { fg = c.fg })
hi("@module",                   { fg = c.fg,         italic = true })

hi("@tag",                      { fg = c.pink })
hi("@tag.delimiter",            { fg = c.aqua })
hi("@tag.attribute",            { fg = c.lavender })

hi("@attribute",                { fg = c.lavender })
hi("@property",                 { fg = c.pink })

hi("@markup.heading",           { fg = c.lavender,   bold = true })
hi("@markup.link",              { fg = c.periwinkle,       underline = true })
hi("@markup.link.label",        { fg = c.pink })
hi("@markup.raw",               { fg = c.mint })
hi("@markup.italic",            { fg = c.pink,       italic = true })
hi("@markup.bold",              { fg = c.pink,       bold = true })
hi("@markup.list",              { fg = c.periwinkle })
hi("@markup.quote",             { fg = c.aqua,       italic = true })
