local blink = require("blink.cmp")

-- disable LSP diagnostic underlines
local default_diagnostic_settings = {
    underline = false,
    virtual_text = true,
}

local servers = {
    ["rust_analyzer"] = {
        settings = concat_tables({}, default_diagnostic_settings),
    },
    ["clangd"] = {
        settings = concat_tables({}, default_diagnostic_settings),
    },
    ["lua_ls"] = {},
    ["jedi_language_server"] = {},
    ["bashls"] = {},
    ["ts_ls"] = {},
    ["html"] = {},
    ["cssls"] = {},
    ["jsonls"] = {},
    ["roslyn_ls"] = {},
}

-- configure diagnostics
vim.diagnostic.config(default_diagnostic_settings)

for server, options in pairs(servers) do
    if vim.tbl_isempty(options) then
        options = {
            settings = default_diagnostic_settings
        }
    end

    options.capabilities = blink.get_lsp_capabilities(options.capabilities)
    vim.lsp.config(server, options)
    vim.lsp.enable(server)
end
