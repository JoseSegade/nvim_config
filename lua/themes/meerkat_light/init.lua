local M = {}

local colors = {
    -- Background / foreground
    bg        = "#FBF3D5",
    bg_alt    = "#F2EEE7",
    fg        = "#604652",
    fg_alt    = "#5A5954",

    -- Colors 
    rose      = "#D96C8B",
    peach     = "#F29C6F",
    lemon     = "#F5C857",
    mint      = "#43A56F",
    aqua      = "#4BA3C3",
    blue      = "#5D7FD1",
    lavender  = "#A699E1",
    sand      = "#E0DDD5",
    coral     = "#C55050",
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

    -- Base UI
    hl("Normal",       { fg = colors.fg, bg = colors.bg })
    hl("NormalNC",     { fg = colors.fg_alt, bg = colors.bg })
    hl("NormalFloat",  { fg = colors.fg, bg = colors.bg_alt })

    hl("CursorLine",   { bg = colors.bg_alt })
    hl("ColorColumn",  { bg = colors.sand })
    hl("CursorLineNr", { fg = colors.lemon, bold = true })
    hl("LineNr",       { fg = colors.fg_alt })

    hl("VertSplit",    { fg = colors.sand })
    hl("WinSeparator", { fg = colors.sand })

    -- Menus
    hl("Pmenu",        { bg = colors.bg_alt, fg = colors.fg })
    hl("PmenuSel",     { bg = colors.mint, fg = colors.bg })
    hl("PmenuThumb",   { bg = colors.sand })

    -- Syntax
    hl("Comment",      { fg = "#7A746F", italic = true })
    hl("Constant",     { fg = colors.peach })
    hl("String",       { fg = colors.mint })
    hl("Character",    { fg = colors.mint })
    hl("Number",       { fg = colors.lemon })
    hl("Boolean",      { fg = colors.rose })
    hl("Float",        { fg = colors.lemon })

    hl("Identifier",   { fg = colors.blue })
    hl("Function",     { fg = colors.aqua, bold = true })

    hl("Statement",    { fg = colors.rose })
    hl("Conditional",  { fg = colors.rose })
    hl("Repeat",       { fg = colors.rose })
    hl("Label",        { fg = colors.lemon })
    hl("Operator",     { fg = colors.fg })
    hl("Keyword",      { fg = colors.rose, bold = true })

    hl("Exception",    { fg = colors.coral })

    hl("PreProc",      { fg = colors.lemon })
    hl("Include",      { fg = colors.lemon })
    hl("Define",       { fg = colors.lemon })
    hl("Macro",        { fg = colors.lemon })
    hl("PreCondit",    { fg = colors.lemon })

    hl("Type",         { fg = colors.lavender })
    hl("StorageClass", { fg = colors.lavender })
    hl("Structure",    { fg = colors.lavender })
    hl("Typedef",      { fg = colors.lavender })

    hl("Special",      { fg = colors.aqua })
    hl("Delimiter",    { fg = colors.fg_alt })

    hl("Underlined",   { underline = true })
    hl("Error",        { fg = colors.coral })
    hl("Todo",         { fg = colors.lemon, bold = true })

    -- Treesitter
    hl("@comment",          { link = "Comment" })
    hl("@string",           { link = "String" })
    hl("@number",           { link = "Number" })
    hl("@boolean",          { link = "Boolean" })
    hl("@function",         { link = "Function" })
    hl("@variable",         { fg = colors.blue })
    hl("@variable.builtin", { fg = colors.rose })
    hl("@type",             { link = "Type" })
    hl("@keyword",          { link = "Keyword" })
    hl("@conditional",      { link = "Conditional" })
    hl("@repeat",           { link = "Repeat" })
    hl("@field",            { fg = colors.lavender })
    hl("@property",         { fg = colors.lavender })
    hl("@operator",         { fg = colors.fg })
    hl("@punctuation",      { fg = colors.fg_alt })

    -- Diagnostics
    hl("DiagnosticError",       { fg = colors.coral })
    hl("DiagnosticWarn",        { fg = colors.lemon })
    hl("DiagnosticInfo",        { fg = colors.aqua })
    hl("DiagnosticHint",        { fg = colors.pistachio })
    hl("DiagnosticOk",          { fg = colors.mint })

    hl("DiagnosticUnderlineError", { undercurl = true, sp = colors.coral })
    hl("DiagnosticUnderlineWarn",  { undercurl = true, sp = colors.lemon })
    hl("DiagnosticUnderlineInfo",  { undercurl = true, sp = colors.aqua })
    hl("DiagnosticUnderlineHint",  { undercurl = true, sp = colors.pistachio })

    -- LSP
    hl("LspReferenceText",  { bg = colors.aqua })
    hl("LspReferenceRead",  { bg = colors.aqua })
    hl("LspReferenceWrite", { bg = colors.peach })

    hl("LspSignatureActiveParameter", { fg = colors.lemon, bold = true })
    hl("LspInlayHint",                { fg = colors.fg_alt, bg = colors.bg_alt })    
end

return M
