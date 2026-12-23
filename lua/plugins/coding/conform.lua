-- Formatters whose own default is not 4 spaces get it from here, matching
-- config/options.lua. A project's config file always wins over this default.
-- clang-format and taplo ignore .editorconfig, so they follow 'shiftwidth'.
local function unless_configured(files, default_args)
    return function(_, ctx)
        local project_config = vim.fs.find(files, { upward = true, path = ctx.dirname })[1]
        return project_config and {} or default_args(ctx.shiftwidth)
    end
end

return {
    "stevearc/conform.nvim",
    event = "BufWritePre",
    cmd = "ConformInfo",
    keys = {
        {
            "<leader>f",
            function()
                require("conform").format({
                    async = true,
                    lsp_format = "fallback",
                })
            end,
            desc = "Format buffer",
        },
    },
    opts = {
        formatters_by_ft = {
            lua = { "stylua" },
            python = { "ruff_format" },
            sh = { "shfmt" },
            bash = { "shfmt" },
            zsh = { "shfmt" },
            c = { "clang_format" },
            cpp = { "clang_format" },
            javascript = { "prettier" },
            javascriptreact = { "prettier" },
            typescript = { "prettier" },
            typescriptreact = { "prettier" },
            json = { "prettier" },
            jsonc = { "prettier" },
            css = { "prettier" },
            html = { "prettier" },
            markdown = { "prettier" },
            yaml = { "prettier" },
            go = { "goimports" },
            toml = { "taplo" },
        },
        formatters = {
            clang_format = {
                prepend_args = unless_configured({ ".clang-format", "_clang-format" }, function(width)
                    return { ("--style={BasedOnStyle: LLVM, IndentWidth: %d}"):format(width) }
                end),
            },
            prettier = {
                append_args = { "--tab-width=4", "--config-precedence=file-override" },
            },
            stylua = {
                prepend_args = unless_configured({ ".stylua.toml", "stylua.toml", ".editorconfig" }, function(width)
                    return { "--indent-type", "Spaces", "--indent-width", tostring(width) }
                end),
            },
            taplo = {
                -- Options must follow the "format" subcommand.
                args = function(self, ctx)
                    local args = { "format", "--stdin-filepath", "$FILENAME" }
                    local indent_args = unless_configured({ ".taplo.toml", "taplo.toml" }, function(width)
                        return { "--option", "indent_string=" .. (" "):rep(width) }
                    end)
                    vim.list_extend(args, indent_args(self, ctx))
                    return vim.list_extend(args, { "-" })
                end,
            },
        },
        format_on_save = {
            timeout_ms = 500,
            lsp_format = "fallback",
        },
    },
}
