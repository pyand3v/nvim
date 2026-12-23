-- Keep every colorscheme transparent: editor, gutter, floats and Telescope.
-- Many themes (all base16-* ones) paint floating windows with a solid
-- background and colour their borders the same as it, so borders vanish.
-- After any :colorscheme we drop those backgrounds and give borders and
-- titles the normal text colour, so every theme looks the same way.

local transparent_groups = {
    "Normal",
    "NormalNC",
    "NormalFloat",
    "Float",
    "EndOfBuffer",
    "LineNr",
    "LineNrAbove",
    "LineNrBelow",
    "CursorLineNr",
    "SignColumn",
    "FoldColumn",
    "WinSeparator",
    "VertSplit",
    "FloatBorder",
    "FloatTitle",
    "FloatFooter",
}

-- Telescope groups that should keep their background (the highlighted row).
local keep_bg = {
    TelescopeSelection = true,
    TelescopeSelectionCaret = true,
    TelescopeMultiSelection = true,
}

local function get(name)
    return vim.api.nvim_get_hl(0, { name = name, link = false })
end

local function clear_bg(name, fg)
    local hl = get(name)
    hl.bg, hl.ctermbg = nil, nil
    if fg then
        hl.fg = fg
    end
    vim.api.nvim_set_hl(0, name, hl)
end

local function apply_transparency()
    local text_fg = get("Normal").fg

    for _, name in ipairs(transparent_groups) do
        local is_frame = name:match("Border$") or name:match("Title$") or name:match("Footer$")
        clear_bg(name, is_frame and text_fg or nil)
    end

    for name in pairs(vim.api.nvim_get_hl(0, {})) do
        if name:match("^Telescope") and not keep_bg[name] then
            local is_frame = name:match("Border$") or name:match("Title$")
            clear_bg(name, is_frame and text_fg or nil)
        end
    end
end

local group = vim.api.nvim_create_augroup("ConfigTransparentBackground", { clear = true })
vim.api.nvim_create_autocmd("ColorScheme", {
    group = group,
    callback = apply_transparency,
    desc = "Keep colorscheme backgrounds transparent",
})

-- Refresh buffers when files are changed outside of Neovim.
local autoread_group = vim.api.nvim_create_augroup("ConfigAutoRead", { clear = true })
vim.api.nvim_create_autocmd({ "FocusGained", "BufEnter", "CursorHold", "CursorHoldI" }, {
    group = autoread_group,
    command = "checktime",
    desc = "Check for external file changes",
})

-- Default to a width of 4 in every file; .editorconfig may override it. Some
-- filetype plugins (yaml, ruby, zig) pick another width. 'expandtab' is left
-- alone because Go and Makefiles need real tabs, which then display 4 wide.
vim.api.nvim_create_autocmd("FileType", {
    group = vim.api.nvim_create_augroup("fixed_indent_width", { clear = true }),
    callback = function(args)
        local editorconfig = vim.b[args.buf].editorconfig or {}
        if vim.bo[args.buf].buftype ~= "" or editorconfig.indent_size or editorconfig.tab_width then
            return
        end
        vim.bo[args.buf].tabstop = 4
        vim.bo[args.buf].softtabstop = 4
        vim.bo[args.buf].shiftwidth = 4
    end,
    desc = "Default to an indent width of 4 in every filetype",
})
