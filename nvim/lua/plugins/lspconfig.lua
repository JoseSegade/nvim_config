return {
    "neovim/nvim-lspconfig",
    dependencies = {
        { "mason-org/mason.nvim", opts = {} },
        { "mason-org/mason-lspconfig.nvim", opts = {
            ensure_installed = { 
                "lua_ls",
                "pyright",
                "clang",
                "astro",
                "ts_ls",
                "tailwindcss",
            }, 
            automatic_installation = true,
        } },
    },
    config = function()
        local capabilities = vim.lsp.protocol.make_client_capabilities()
        capabilities.textDocument.completion.completionItem.snippetSupport = true

        require("lspconfig").lua_ls.setup({ capabilities = capabilities })
        require("lspconfig").pyright.setup({ capabilities = capabilities })
        require("lspconfig").clangd.setup({ capabilities = capabilities })
        require("lspconfig").ts_ls.setup({ capabilities = capabilities })
        require("lspconfig").astro.setup({ capabilities = capabilities })
        require("lspconfig").tailwindcss.setup({ 
            capabilities = capabilities,
            filetypes = { 
                "astro",
                "html", 
                "css", 
                "javascript", 
                "typescript", 
                "tsx",
            },
        })
    end
}
