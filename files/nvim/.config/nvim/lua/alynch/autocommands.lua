-- set filetype xml for extension .axaml
vim.api.nvim_create_autocmd('BufRead', {
    desc = 'set xml filetype for axaml',
    pattern = '*.axaml',
    callback = function() vim.bo.filetype = 'xml' end,
})

local function strip_hl_attrs()
    local attrs = { "italic", "underline", "undercurl", "underdouble", "underdotted", "underdashed" }
    for name in pairs(vim.api.nvim_get_hl(0, {})) do
        local hl = vim.api.nvim_get_hl(0, { name = name, link = false })
        local changed = false
        for _, attr in ipairs(attrs) do
            if hl[attr] then
                hl[attr] = nil
                changed = true
            end
            if hl.cterm and hl.cterm[attr] then
                hl.cterm[attr] = nil
                changed = true
            end
        end
        if changed then
            vim.api.nvim_set_hl(0, name, hl)
        end
    end
end

strip_hl_attrs()
vim.api.nvim_create_autocmd("ColorScheme", {
	callback = strip_hl_attrs,
})
