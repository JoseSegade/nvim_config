return {
    "neovim/nvim-lspconfig",
    dependencies = {
        { "mason-org/mason.nvim", opts = {} },
        { "mason-org/mason-lspconfig.nvim", opts = {
            ensure_installed = {
                "lua_ls",
                "pyright",
                "clangd",
                "astro",
                "ts_ls",
                "tailwindcss",
                "html",
                "emmet_language_server",
            },
            automatic_installation = true,
        } },
    },
    config = function()
        local capabilities = vim.lsp.protocol.make_client_capabilities()
        capabilities.textDocument.completion.completionItem.snippetSupport = true

        local function setup(name, opts)
            vim.lsp.config(name, vim.tbl_deep_extend("force", {
                capabilities = capabilities,
            }, opts or {}))
            vim.lsp.enable(name)
        end

        setup("lua_ls")
        setup("pyright")
        setup("clangd")
        setup("ts_ls")
        setup("astro")
        setup("html")
        setup("tailwindcss", {
            filetypes = {
                "astro",
                "html",
                "css",
                "javascript",
                "typescript",
                "tsx",
            }
        })
        setup("emmet_language_server", {
            filetypes = {
                "css",
                "html",
                "javascriptreact",
                "typescriptreact",
                "astro",
                "vue",
                "svelte",
            },
            init_options = {
                showExpandedAbbreviation = "always",
                showAbbreviationSuggestions = true,
                showSuggestionsAsSnippets = true,
                includeLanguages = {
                    astro = "html",
                    vue = "html",
                    svelte = "html",
                },
            },
        })

        setup("texlab", {
            settings = {
                textlab = {
                    build = {
                        executable = "latexmk",
                        args = {
                            "-pdf",
                            "-interaction=nonstopmode",
                            "-synctex=1",
                            "%f",
                        },
                        onSave = true,
                    },
                    chktex = {
                        onOpenAndSave = true,
                    },
                    formatterLineLength = 80,
                },
            },
        })


       -- lspconfig.lua_ls.setup({ capabilities = capabilities })
        -- lspconfig.pyright.setup({ capabilities = capabilities })
        -- lspconfig.clangd.setup({ capabilities = capabilities })
        -- lspconfig.ts_ls.setup({ capabilities = capabilities })
        -- lspconfig.astro.setup({ capabilities = capabilities })
        -- lspconfig.html.setup({ capabilities = capabilities })
        -- lspconfig.tailwindcss.setup({
        --     capabilities = capabilities,
        --     filetypes = {
        --         "astro",
        --         "html",
        --         "css",
        --         "javascript",
        --         "typescript",
        --         "tsx",
        --     },
        -- })
        -- lspconfig.emmet_language_server.setup({
        --     capabilities = capabilities,
        --     filetypes = {
        --         "css",
        --         "html",
        --         "javascriptreact",
        --         "typescriptreact",
        --         "astro",
        --         "vue",
        --         "svelte",
        --     },
        --     init_options = {
        --         showExpandedAbbreviation = "always",
        --         showAbbreviationSuggestions = true,
        --         showSuggestionsAsSnippets = true,
        --         includeLanguages = {
        --             astro = "html",
        --             vue = "html",
        --             svelte = "html",
        --         },
        --     },
        -- })
        -- lspconfig.texlab.setup({
        --     settings = {
        --         textlab = {
        --             build = {
        --                 executable = "latexmk",
        --                 args = {
        --                     "-pdf",
        --                     "-interaction=nonstopmode",
        --                     "-synctex=1",
        --                     "%f",
        --                 },
        --                 onSave = true,
        --             },
        --             chktex = {
        --                 onOpenAndSave = true,
        --             },
        --             formatterLineLength = 80,
        --         },
        --     },
        -- })
    end
}
