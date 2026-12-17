-- Keep the editor background transparent after every colorscheme change,
-- including the gutter (line numbers, signs, folds) so no solid strip shows.
local transparent_groups = {
    "Normal", "NormalNC", "NormalFloat", "Float", "EndOfBuffer",
    "LineNr", "LineNrAbove", "LineNrBelow", "CursorLineNr",
    "SignColumn", "FoldColumn",
}

local function apply_transparency()
    for _, name in ipairs(transparent_groups) do
        -- Keep the group's colours, drop only its background.
        local hl = vim.api.nvim_get_hl(0, { name = name, link = false })
        hl.bg, hl.ctermbg = nil, nil
        vim.api.nvim_set_hl(0, name, hl)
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
