-- budamkai highlight definitions
-- Covers: Neovim built-ins, Treesitter, LSP, Diagnostic, and common plugins.

local M = {}

local function hi(group, opts)
  vim.api.nvim_set_hl(0, group, opts)
end

function M.setup()
  local c = require("budamkai.palette").colors

  -- -------------------------------------------------------------------------
  -- Editor chrome
  -- -------------------------------------------------------------------------
  hi("Normal",          { fg = c.fg,         bg = c.bg })
  hi("NormalFloat",     { fg = c.fg,         bg = c.bg_subtle })
  hi("NormalNC",        { fg = c.fg_subtle,  bg = c.bg })
  hi("ColorColumn",     { bg = c.bg_subtle })
  hi("Conceal",         { fg = c.comment })
  hi("CursorColumn",    { bg = c.bg_subtle })
  hi("CursorLine",      { bg = c.bg_subtle })
  hi("CursorLineNr",    { fg = c.blue,       bold = true })
  hi("LineNr",          { fg = c.line_nr })
  hi("SignColumn",      { fg = c.comment,    bg = c.bg })
  hi("FoldColumn",      { fg = c.comment,    bg = c.bg })
  hi("Folded",          { fg = c.comment,    bg = c.bg_raised, italic = true })
  hi("VertSplit",       { fg = c.border,     bg = c.bg })
  hi("WinSeparator",    { fg = c.border,     bg = c.bg })
  hi("EndOfBuffer",     { fg = c.bg })
  hi("NonText",         { fg = c.border })
  hi("Whitespace",      { fg = c.border })
  hi("SpecialKey",      { fg = c.comment })
  hi("MatchParen",      { fg = c.orange,     bold = true, underline = true })

  -- -------------------------------------------------------------------------
  -- Cursor and selection
  -- -------------------------------------------------------------------------
  hi("Cursor",          { fg = c.bg,         bg = c.cursor })
  hi("lCursor",         { fg = c.bg,         bg = c.cursor })
  hi("CursorIM",        { fg = c.bg,         bg = c.cursor })
  hi("TermCursor",      { fg = c.bg,         bg = c.cursor })
  hi("Visual",          { bg = c.visual })
  hi("VisualNOS",       { bg = c.visual })

  -- -------------------------------------------------------------------------
  -- Search and substitution
  -- -------------------------------------------------------------------------
  hi("Search",          { fg = c.bg,         bg = c.yellow })
  hi("IncSearch",       { fg = c.bg,         bg = c.orange })
  hi("CurSearch",       { fg = c.bg,         bg = c.orange })
  hi("Substitute",      { fg = c.bg,         bg = c.red })

  -- -------------------------------------------------------------------------
  -- Status and tab line
  -- -------------------------------------------------------------------------
  hi("StatusLine",      { fg = c.fg,         bg = c.bg_subtle })
  hi("StatusLineNC",    { fg = c.fg_subtle,  bg = c.bg_subtle })
  hi("TabLine",         { fg = c.fg_subtle,  bg = c.bg_subtle })
  hi("TabLineSel",      { fg = c.fg,         bg = c.bg,       bold = true })
  hi("TabLineFill",     { bg = c.bg_subtle })
  hi("WinBar",          { fg = c.fg,         bg = c.bg_subtle })
  hi("WinBarNC",        { fg = c.fg_subtle,  bg = c.bg_subtle })

  -- -------------------------------------------------------------------------
  -- Popup menu (completion)
  -- -------------------------------------------------------------------------
  hi("Pmenu",           { fg = c.fg,         bg = c.bg_subtle })
  hi("PmenuSel",        { fg = c.fg,         bg = c.visual,   bold = true })
  hi("PmenuSbar",       { bg = c.bg_raised })
  hi("PmenuThumb",      { bg = c.border })
  hi("PmenuKind",       { fg = c.blue,       bg = c.bg_subtle })
  hi("PmenuKindSel",    { fg = c.blue,       bg = c.visual })
  hi("PmenuExtra",      { fg = c.comment,    bg = c.bg_subtle })
  hi("PmenuExtraSel",   { fg = c.fg_subtle,  bg = c.visual })

  -- -------------------------------------------------------------------------
  -- Messages and prompts
  -- -------------------------------------------------------------------------
  hi("MsgArea",         { fg = c.fg,         bg = c.bg })
  hi("ModeMsg",         { fg = c.green,      bold = true })
  hi("MoreMsg",         { fg = c.cyan })
  hi("Question",        { fg = c.blue })
  hi("ErrorMsg",        { fg = c.red,        bold = true })
  hi("WarningMsg",      { fg = c.yellow,     bold = true })

  -- -------------------------------------------------------------------------
  -- Spell checking
  -- -------------------------------------------------------------------------
  hi("SpellBad",        { sp = c.red,        undercurl = true })
  hi("SpellCap",        { sp = c.yellow,     undercurl = true })
  hi("SpellLocal",      { sp = c.cyan,       undercurl = true })
  hi("SpellRare",       { sp = c.magenta,    undercurl = true })

  -- -------------------------------------------------------------------------
  -- Diff
  -- -------------------------------------------------------------------------
  hi("DiffAdd",         { bg = c.diff_add })
  hi("DiffChange",      { bg = c.diff_change })
  hi("DiffDelete",      { fg = c.red,        bg = c.diff_delete })
  hi("DiffText",        { bg = c.diff_text })
  hi("Added",           { fg = c.green })
  hi("Changed",         { fg = c.blue })
  hi("Removed",         { fg = c.red })

  -- -------------------------------------------------------------------------
  -- Standard syntax groups
  -- -------------------------------------------------------------------------
  hi("Comment",         { fg = c.comment,    italic = true })
  hi("Constant",        { fg = c.orange })
  hi("String",          { fg = c.green })
  hi("Character",       { fg = c.green })
  hi("Number",          { fg = c.orange })
  hi("Float",           { fg = c.orange })
  hi("Boolean",         { fg = c.orange })
  hi("Identifier",      { fg = c.fg })
  hi("Function",        { fg = c.blue })
  hi("Statement",       { fg = c.magenta })
  hi("Conditional",     { fg = c.magenta })
  hi("Repeat",          { fg = c.magenta })
  hi("Label",           { fg = c.yellow })
  hi("Operator",        { fg = c.cyan })
  hi("Keyword",         { fg = c.magenta,    bold = true })
  hi("Exception",       { fg = c.red })
  hi("PreProc",         { fg = c.cyan })
  hi("Include",         { fg = c.cyan })
  hi("Define",          { fg = c.cyan })
  hi("Macro",           { fg = c.cyan })
  hi("PreCondit",       { fg = c.cyan })
  hi("Type",            { fg = c.yellow })
  hi("StorageClass",    { fg = c.yellow })
  hi("Structure",       { fg = c.yellow })
  hi("Typedef",         { fg = c.yellow })
  hi("Special",         { fg = c.orange })
  hi("SpecialChar",     { fg = c.orange })
  hi("Tag",             { fg = c.blue })
  hi("Delimiter",       { fg = c.fg_subtle })
  hi("SpecialComment",  { fg = c.comment,    italic = true, bold = true })
  hi("Debug",           { fg = c.orange })
  hi("Underlined",      { underline = true })
  hi("Ignore",          { fg = c.comment })
  hi("Error",           { fg = c.red,        bold = true })
  hi("Todo",            { fg = c.bg,         bg = c.yellow, bold = true })

  -- -------------------------------------------------------------------------
  -- Treesitter (nvim-treesitter highlight groups, @-prefixed)
  -- -------------------------------------------------------------------------
  hi("@comment",                    { link = "Comment" })
  hi("@comment.documentation",      { fg = c.comment, italic = true })
  hi("@error",                      { fg = c.red })
  hi("@none",                       { })
  hi("@preproc",                    { link = "PreProc" })
  hi("@define",                     { link = "Define" })
  hi("@operator",                   { link = "Operator" })

  hi("@punctuation.delimiter",      { fg = c.fg_subtle })
  hi("@punctuation.bracket",        { fg = c.fg_subtle })
  hi("@punctuation.special",        { fg = c.cyan })

  hi("@string",                     { link = "String" })
  hi("@string.documentation",       { fg = c.green, italic = true })
  hi("@string.regex",               { fg = c.cyan })
  hi("@string.escape",              { fg = c.orange })
  hi("@string.special",             { fg = c.orange })
  hi("@character",                  { link = "Character" })
  hi("@character.special",          { fg = c.orange })
  hi("@boolean",                    { link = "Boolean" })
  hi("@number",                     { link = "Number" })
  hi("@float",                      { link = "Float" })

  hi("@function",                   { fg = c.blue })
  hi("@function.builtin",           { fg = c.cyan })
  hi("@function.call",              { fg = c.blue })
  hi("@function.macro",             { fg = c.cyan })
  hi("@method",                     { fg = c.blue })
  hi("@method.call",                { fg = c.blue })
  hi("@constructor",                { fg = c.yellow })
  hi("@parameter",                  { fg = c.fg })
  hi("@parameter.reference",        { fg = c.fg })

  hi("@keyword",                    { link = "Keyword" })
  hi("@keyword.function",           { fg = c.magenta, bold = true })
  hi("@keyword.operator",           { fg = c.cyan })
  hi("@keyword.return",             { fg = c.magenta })
  hi("@keyword.import",             { fg = c.cyan })
  hi("@keyword.storage",            { fg = c.yellow })
  hi("@keyword.repeat",             { fg = c.magenta })
  hi("@keyword.exception",          { fg = c.red })
  hi("@keyword.conditional",        { fg = c.magenta })
  hi("@keyword.conditional.ternary",{ fg = c.cyan })
  hi("@keyword.directive",          { fg = c.cyan })
  hi("@keyword.directive.define",   { fg = c.cyan })

  hi("@variable",                   { fg = c.fg })
  hi("@variable.builtin",           { fg = c.orange })
  hi("@variable.parameter",         { fg = c.fg })
  hi("@variable.member",            { fg = c.fg })

  hi("@type",                       { link = "Type" })
  hi("@type.builtin",               { fg = c.yellow, italic = true })
  hi("@type.definition",            { fg = c.yellow })
  hi("@type.qualifier",             { fg = c.yellow })

  hi("@attribute",                  { fg = c.orange })
  hi("@property",                   { fg = c.fg })

  hi("@namespace",                  { fg = c.yellow })
  hi("@module",                     { fg = c.yellow })
  hi("@module.builtin",             { fg = c.orange })
  hi("@label",                      { link = "Label" })
  hi("@tag",                        { fg = c.red })
  hi("@tag.attribute",              { fg = c.yellow })
  hi("@tag.delimiter",              { fg = c.fg_subtle })
  hi("@markup.heading",             { fg = c.blue, bold = true })
  hi("@markup.italic",              { italic = true })
  hi("@markup.strong",              { bold = true })
  hi("@markup.strikethrough",       { strikethrough = true })
  hi("@markup.underline",           { underline = true })
  hi("@markup.link",                { fg = c.cyan, underline = true })
  hi("@markup.link.url",            { fg = c.cyan, underline = true })
  hi("@markup.link.label",          { fg = c.blue })
  hi("@markup.raw",                 { fg = c.green })
  hi("@markup.raw.block",           { fg = c.green })
  hi("@markup.list",                { fg = c.blue })
  hi("@markup.list.checked",        { fg = c.green })
  hi("@markup.list.unchecked",      { fg = c.comment })

  hi("@diff.plus",                  { fg = c.green })
  hi("@diff.minus",                 { fg = c.red })
  hi("@diff.delta",                 { fg = c.yellow })

  -- -------------------------------------------------------------------------
  -- LSP semantic token highlights
  -- -------------------------------------------------------------------------
  hi("@lsp.type.class",             { fg = c.yellow })
  hi("@lsp.type.comment",           { link = "Comment" })
  hi("@lsp.type.decorator",         { fg = c.orange })
  hi("@lsp.type.enum",              { fg = c.yellow })
  hi("@lsp.type.enumMember",        { fg = c.orange })
  hi("@lsp.type.event",             { fg = c.orange })
  hi("@lsp.type.function",          { fg = c.blue })
  hi("@lsp.type.interface",         { fg = c.cyan })
  hi("@lsp.type.keyword",           { link = "Keyword" })
  hi("@lsp.type.macro",             { fg = c.cyan })
  hi("@lsp.type.method",            { fg = c.blue })
  hi("@lsp.type.modifier",          { fg = c.yellow })
  hi("@lsp.type.namespace",         { fg = c.yellow })
  hi("@lsp.type.number",            { link = "Number" })
  hi("@lsp.type.operator",          { link = "Operator" })
  hi("@lsp.type.parameter",         { fg = c.fg })
  hi("@lsp.type.property",          { fg = c.fg })
  hi("@lsp.type.regexp",            { fg = c.cyan })
  hi("@lsp.type.string",            { link = "String" })
  hi("@lsp.type.struct",            { fg = c.yellow })
  hi("@lsp.type.type",              { fg = c.yellow })
  hi("@lsp.type.typeParameter",     { fg = c.yellow, italic = true })
  hi("@lsp.type.variable",          { fg = c.fg })

  -- -------------------------------------------------------------------------
  -- Diagnostics
  -- -------------------------------------------------------------------------
  hi("DiagnosticError",             { fg = c.error })
  hi("DiagnosticWarn",              { fg = c.warning })
  hi("DiagnosticInfo",              { fg = c.info })
  hi("DiagnosticHint",              { fg = c.hint })
  hi("DiagnosticOk",                { fg = c.ok })
  hi("DiagnosticVirtualTextError",  { fg = c.error,   bg = c.diff_delete, italic = true })
  hi("DiagnosticVirtualTextWarn",   { fg = c.warning, bg = c.diff_change, italic = true })
  hi("DiagnosticVirtualTextInfo",   { fg = c.info,    bg = c.diff_change, italic = true })
  hi("DiagnosticVirtualTextHint",   { fg = c.hint,    bg = c.diff_change, italic = true })
  hi("DiagnosticUnderlineError",    { sp = c.error,   undercurl = true })
  hi("DiagnosticUnderlineWarn",     { sp = c.warning, undercurl = true })
  hi("DiagnosticUnderlineInfo",     { sp = c.info,    undercurl = true })
  hi("DiagnosticUnderlineHint",     { sp = c.hint,    undercurl = true })
  hi("DiagnosticSignError",         { fg = c.error })
  hi("DiagnosticSignWarn",          { fg = c.warning })
  hi("DiagnosticSignInfo",          { fg = c.info })
  hi("DiagnosticSignHint",          { fg = c.hint })
  hi("DiagnosticFloatingError",     { fg = c.error })
  hi("DiagnosticFloatingWarn",      { fg = c.warning })
  hi("DiagnosticFloatingInfo",      { fg = c.info })
  hi("DiagnosticFloatingHint",      { fg = c.hint })

  -- -------------------------------------------------------------------------
  -- LSP references and code lens
  -- -------------------------------------------------------------------------
  hi("LspReferenceText",            { bg = c.visual })
  hi("LspReferenceRead",            { bg = c.visual })
  hi("LspReferenceWrite",           { bg = c.visual, bold = true })
  hi("LspCodeLens",                 { fg = c.comment, italic = true })
  hi("LspCodeLensSeparator",        { fg = c.border })
  hi("LspSignatureActiveParameter", { fg = c.orange, bold = true })
  hi("LspInlayHint",                { fg = c.comment, bg = c.bg_subtle, italic = true })

  -- -------------------------------------------------------------------------
  -- Nvim-cmp
  -- -------------------------------------------------------------------------
  hi("CmpItemAbbr",            { fg = c.fg })
  hi("CmpItemAbbrDeprecated",  { fg = c.comment,  strikethrough = true })
  hi("CmpItemAbbrMatch",       { fg = c.blue,     bold = true })
  hi("CmpItemAbbrMatchFuzzy",  { fg = c.cyan,     bold = true })
  hi("CmpItemMenu",            { fg = c.comment,  italic = true })
  hi("CmpItemKindText",        { fg = c.fg })
  hi("CmpItemKindMethod",      { fg = c.blue })
  hi("CmpItemKindFunction",    { fg = c.blue })
  hi("CmpItemKindConstructor", { fg = c.yellow })
  hi("CmpItemKindField",       { fg = c.fg })
  hi("CmpItemKindVariable",    { fg = c.fg })
  hi("CmpItemKindClass",       { fg = c.yellow })
  hi("CmpItemKindInterface",   { fg = c.cyan })
  hi("CmpItemKindModule",      { fg = c.yellow })
  hi("CmpItemKindProperty",    { fg = c.fg })
  hi("CmpItemKindUnit",        { fg = c.orange })
  hi("CmpItemKindValue",       { fg = c.orange })
  hi("CmpItemKindEnum",        { fg = c.yellow })
  hi("CmpItemKindKeyword",     { fg = c.magenta })
  hi("CmpItemKindSnippet",     { fg = c.green })
  hi("CmpItemKindColor",       { fg = c.orange })
  hi("CmpItemKindFile",        { fg = c.fg })
  hi("CmpItemKindReference",   { fg = c.red })
  hi("CmpItemKindFolder",      { fg = c.blue })
  hi("CmpItemKindEnumMember",  { fg = c.orange })
  hi("CmpItemKindConstant",    { fg = c.orange })
  hi("CmpItemKindStruct",      { fg = c.yellow })
  hi("CmpItemKindEvent",       { fg = c.orange })
  hi("CmpItemKindOperator",    { fg = c.cyan })
  hi("CmpItemKindTypeParameter", { fg = c.yellow })

  -- -------------------------------------------------------------------------
  -- Telescope
  -- -------------------------------------------------------------------------
  hi("TelescopeNormal",         { fg = c.fg,        bg = c.bg_subtle })
  hi("TelescopeBorder",         { fg = c.border,    bg = c.bg_subtle })
  hi("TelescopePromptNormal",   { fg = c.fg,        bg = c.bg_raised })
  hi("TelescopePromptBorder",   { fg = c.border,    bg = c.bg_raised })
  hi("TelescopePromptPrefix",   { fg = c.blue })
  hi("TelescopePromptCounter",  { fg = c.comment })
  hi("TelescopeResultsNormal",  { fg = c.fg,        bg = c.bg_subtle })
  hi("TelescopeResultsBorder",  { fg = c.border,    bg = c.bg_subtle })
  hi("TelescopePreviewNormal",  { fg = c.fg,        bg = c.bg })
  hi("TelescopePreviewBorder",  { fg = c.border,    bg = c.bg })
  hi("TelescopeSelection",      { fg = c.fg,        bg = c.visual,  bold = true })
  hi("TelescopeSelectionCaret", { fg = c.orange })
  hi("TelescopeMultiSelection", { fg = c.cyan })
  hi("TelescopeMatching",       { fg = c.blue,      bold = true })
  hi("TelescopeTitle",          { fg = c.bg,        bg = c.blue,    bold = true })

  -- -------------------------------------------------------------------------
  -- Nvim-tree
  -- -------------------------------------------------------------------------
  hi("NvimTreeNormal",           { fg = c.fg,       bg = c.bg_subtle })
  hi("NvimTreeNormalFloat",      { fg = c.fg,       bg = c.bg_subtle })
  hi("NvimTreeWinSeparator",     { fg = c.border,   bg = c.bg })
  hi("NvimTreeFolderName",       { fg = c.blue })
  hi("NvimTreeFolderIcon",       { fg = c.blue })
  hi("NvimTreeOpenedFolderName", { fg = c.blue,     bold = true })
  hi("NvimTreeRootFolder",       { fg = c.orange,   bold = true })
  hi("NvimTreeEmptyFolderName",  { fg = c.comment })
  hi("NvimTreeFileName",         { fg = c.fg })
  hi("NvimTreeExecFile",         { fg = c.green,    bold = true })
  hi("NvimTreeOpenedFile",       { fg = c.fg,       bold = true })
  hi("NvimTreeModifiedFile",     { fg = c.yellow })
  hi("NvimTreeSymlink",          { fg = c.cyan })
  hi("NvimTreeSpecialFile",      { fg = c.magenta })
  hi("NvimTreeImageFile",        { fg = c.orange })
  hi("NvimTreeIndentMarker",     { fg = c.border })
  hi("NvimTreeGitDirty",         { fg = c.yellow })
  hi("NvimTreeGitStaged",        { fg = c.green })
  hi("NvimTreeGitMerge",         { fg = c.orange })
  hi("NvimTreeGitRenamed",       { fg = c.cyan })
  hi("NvimTreeGitNew",           { fg = c.green })
  hi("NvimTreeGitDeleted",       { fg = c.red })

  -- -------------------------------------------------------------------------
  -- Gitsigns
  -- -------------------------------------------------------------------------
  hi("GitSignsAdd",             { fg = c.green })
  hi("GitSignsChange",          { fg = c.blue })
  hi("GitSignsDelete",          { fg = c.red })
  hi("GitSignsAddNr",           { fg = c.green })
  hi("GitSignsChangeNr",        { fg = c.blue })
  hi("GitSignsDeleteNr",        { fg = c.red })
  hi("GitSignsAddLn",           { bg = c.diff_add })
  hi("GitSignsChangeLn",        { bg = c.diff_change })
  hi("GitSignsDeleteLn",        { bg = c.diff_delete })
  hi("GitSignsCurrentLineBlame",{ fg = c.comment, italic = true })

  -- -------------------------------------------------------------------------
  -- Which-key
  -- -------------------------------------------------------------------------
  hi("WhichKey",          { fg = c.blue })
  hi("WhichKeyGroup",     { fg = c.magenta })
  hi("WhichKeyDesc",      { fg = c.fg })
  hi("WhichKeySeparator", { fg = c.border })
  hi("WhichKeyBorder",    { fg = c.border,    bg = c.bg_subtle })
  hi("WhichKeyNormal",    { fg = c.fg,        bg = c.bg_subtle })

  -- -------------------------------------------------------------------------
  -- Indent-blankline
  -- -------------------------------------------------------------------------
  hi("IblIndent",         { fg = c.border })
  hi("IblScope",          { fg = c.comment })
  hi("IndentBlanklineChar",           { fg = c.border })
  hi("IndentBlanklineContextChar",    { fg = c.comment })

  -- -------------------------------------------------------------------------
  -- Mini.nvim (mini.statusline, mini.tabline, mini.indentscope)
  -- -------------------------------------------------------------------------
  hi("MiniStatuslineModeNormal",  { fg = c.bg,  bg = c.blue,    bold = true })
  hi("MiniStatuslineModeInsert",  { fg = c.bg,  bg = c.green,   bold = true })
  hi("MiniStatuslineModeVisual",  { fg = c.bg,  bg = c.magenta, bold = true })
  hi("MiniStatuslineModeReplace", { fg = c.bg,  bg = c.red,     bold = true })
  hi("MiniStatuslineModeCommand", { fg = c.bg,  bg = c.orange,  bold = true })
  hi("MiniStatuslineModeOther",   { fg = c.bg,  bg = c.cyan,    bold = true })
  hi("MiniStatuslineDevinfo",     { fg = c.fg,  bg = c.bg_raised })
  hi("MiniStatuslineFilename",    { fg = c.fg,  bg = c.bg_subtle })
  hi("MiniStatuslineFileinfo",    { fg = c.fg,  bg = c.bg_raised })
  hi("MiniStatuslineInactive",    { fg = c.fg_subtle, bg = c.bg_subtle })
  hi("MiniIndentscopeSymbol",     { fg = c.comment })
  hi("MiniCursorword",            { bg = c.visual })

  -- -------------------------------------------------------------------------
  -- Lualine (fallback via StatusLine link for custom components)
  -- -------------------------------------------------------------------------
  -- lualine picks up Normal/StatusLine for its base; set theme via lualine_theme

  -- -------------------------------------------------------------------------
  -- Neogit / Fugitive
  -- -------------------------------------------------------------------------
  hi("NeogitBranch",              { fg = c.magenta, bold = true })
  hi("NeogitRemote",              { fg = c.cyan })
  hi("NeogitHunkHeader",          { fg = c.blue,    bg = c.bg_raised })
  hi("NeogitHunkHeaderHighlight", { fg = c.blue,    bg = c.visual, bold = true })
  hi("NeogitDiffAdd",             { fg = c.green,   bg = c.diff_add })
  hi("NeogitDiffDelete",          { fg = c.red,     bg = c.diff_delete })
  hi("NeogitDiffContext",         { fg = c.fg,      bg = c.bg })
  hi("NeogitDiffAddHighlight",    { fg = c.bright_green, bg = c.diff_add })
  hi("NeogitDiffDeleteHighlight", { fg = c.bright_red,   bg = c.diff_delete })
  hi("NeogitDiffContextHighlight",{ fg = c.fg,           bg = c.bg_raised })

  -- -------------------------------------------------------------------------
  -- Terminal colors (vim.g.terminal_color_*)
  -- -------------------------------------------------------------------------
  vim.g.terminal_color_0  = c.black
  vim.g.terminal_color_1  = c.red
  vim.g.terminal_color_2  = c.green
  vim.g.terminal_color_3  = c.yellow
  vim.g.terminal_color_4  = c.blue
  vim.g.terminal_color_5  = c.magenta
  vim.g.terminal_color_6  = c.cyan
  vim.g.terminal_color_7  = c.white
  vim.g.terminal_color_8  = c.bright_black
  vim.g.terminal_color_9  = c.bright_red
  vim.g.terminal_color_10 = c.bright_green
  vim.g.terminal_color_11 = c.bright_yellow
  vim.g.terminal_color_12 = c.bright_blue
  vim.g.terminal_color_13 = c.bright_magenta
  vim.g.terminal_color_14 = c.bright_cyan
  vim.g.terminal_color_15 = c.bright_white
end

return M
