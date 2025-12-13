local M = {}

local colors = {
    -- Background / foreground
    bg        = "#FBF3D5",
    bg_alt    = "#DBD3B4",
    fg        = "#604652",
    fg_alt    = "#5A5954",
    fg_soft   = "#D6CFB6",

    -- Colors 
    pink      = "#ED45A4",
    brown     = "#82542E",
    orange    = "#D44C0D",
    green     = "#43A56F",
    aqua      = "#4BA3C3",
    blue      = "#2786C4",
    lavender  = "#A86BC9",
    sand      = "#E0DDD5",
    red       = "#C70A0A",
    pistachio = "#38B2AC",
}

local function hl(group, opts)
    vim.api.nvim_set_hl(0, group, opts)
end

function M.colorscheme()
    vim.cmd("highlight clear")
    vim.cmd("syntax reset")

    vim.o.background = "light"
    vim.g.colors_name = "meerkat-light"

    -- Tabs
    vim.opt.list = true
    vim.opt.listchars:append("leadmultispace: │  ")

    -- Base UI
    hl("Normal",       { fg = colors.fg, bg = colors.bg })
    hl("NormalNC",     { fg = colors.fg_alt, bg = colors.bg })
    hl("NormalFloat",  { fg = colors.fg, bg = colors.bg_alt })

    hl("CursorLine",   { bg = colors.bg_alt })
    hl("ColorColumn",  { bg = colors.sand })
    hl("CursorLineNr", { fg = colors.orange, bold = true })
    hl("LineNr",       { fg = colors.fg_alt })

    hl("VertSplit",    { fg = colors.sand })
    hl("WinSeparator", { fg = colors.sand })

    hl("Visual", { bg = colors.bg_alt })

    hl("Cursor", { bg = colors.bg_alt })
    hl("iCursor", { bg = colors.bg_alt })

    hl("Whitespace", { fg = colors.fg_soft })

    -- Menus
    hl("Pmenu",        { bg = colors.bg_alt, fg = colors.fg })
    hl("PmenuSel",     { bg = colors.green, fg = colors.bg })
    hl("PmenuThumb",   { bg = colors.sand })
    
    -- Syntax
    hl("Comment",      { fg = "#7A746F", italic = true })
    hl("Constant",     { fg = colors.blue })
    hl("String",       { fg = colors.green })
    hl("Character",    { fg = colors.green })
    hl("Number",       { fg = colors.blue })
    hl("Boolean",      { fg = colors.pink })
    hl("Float",        { fg = colors.blue })

    hl("Identifier",   { fg = colors.red })
    hl("Function",     { fg = colors.red })

    hl("Statement",    { fg = colors.pink })
    hl("Conditional",  { fg = colors.pink })
    hl("Repeat",       { fg = colors.pink })
    hl("Label",        { fg = colors.orange })
    hl("Operator",     { fg = colors.fg })
    hl("Keyword",      { fg = colors.orange })

    hl("Exception",    { fg = colors.red })

    hl("PreProc",      { fg = colors.orange })
    hl("Include",      { fg = colors.orange })
    hl("Define",       { fg = colors.orange })
    hl("Macro",        { fg = colors.orange })
    hl("PreCondit",    { fg = colors.orange })

    hl("Type",         { fg = colors.lavender })
    hl("StorageClass", { fg = colors.lavender })
    hl("Structure",    { fg = colors.lavender })
    hl("Typedef",      { fg = colors.lavender })

    hl("Special",      { fg = colors.aqua })
    hl("Delimiter",    { fg = colors.fg_alt })

    hl("Underlined",   { underline = true })
    hl("Error",        { fg = colors.red })
    hl("Todo",         { fg = colors.orange, bold = true })

    -- Treesitter
    hl("@comment",          { link = "Comment" })
    hl("@string",           { link = "String" })
    hl("@number",           { link = "Number" })
    hl("@boolean",          { link = "Boolean" })
    hl("@function",         { link = "Function" })
    hl("@variable",         { fg = colors.brown })
    hl("@variable.builtin", { fg = colors.pink })
    hl("@type",             { link = "Type" })
    hl("@keyword",          { link = "Keyword" })
    hl("@conditional",      { link = "Conditional" })
    hl("@repeat",           { link = "Repeat" })
    hl("@field",            { fg = colors.lavender })
    hl("@property",         { fg = colors.lavender })
    hl("@operator",         { fg = colors.fg })
    hl("@punctuation",      { fg = colors.fg_alt })

    -- Diagnostics
    hl("DiagnosticError",       { fg = colors.red })
    hl("DiagnosticWarn",        { fg = colors.orange })
    hl("DiagnosticInfo",        { fg = colors.aqua })
    hl("DiagnosticHint",        { fg = colors.pistachio })
    hl("DiagnosticOk",          { fg = colors.green })

    hl("DiagnosticUnderlineError", { undercurl = true, sp = colors.red })
    hl("DiagnosticUnderlineWarn",  { undercurl = true, sp = colors.orange })
    hl("DiagnosticUnderlineInfo",  { undercurl = true, sp = colors.aqua })
    hl("DiagnosticUnderlineHint",  { undercurl = true, sp = colors.pistachio })

    -- LSP
    hl("LspReferenceText",  { bg = colors.aqua })
    hl("LspReferenceRead",  { bg = colors.aqua })
    hl("LspReferenceWrite", { bg = colors.brown })

    hl("LspSignatureActiveParameter", { fg = colors.orange, bold = true })
    hl("LspInlayHint",                { fg = colors.fg_alt, bg = colors.bg_alt })    

    vim.opt.guicursor = "n-v-c:block-Cursor,i:ver25-iCursor,r-cr:hor20-Cursor"
end

return M
