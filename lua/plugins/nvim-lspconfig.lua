local on_attach = require("config.lsp_keymaps").on_attach
local diagnostic_signs = require("util.icons").diagnostic_signs

local config = function()
  require("neoconf").setup({})
  local cmp_nvim_lsp = require("cmp_nvim_lsp")
  local lspconfig = require("lspconfig")
  local capabilities = cmp_nvim_lsp.default_capabilities()

  for type, icon in pairs(diagnostic_signs) do
    local h1 = "DiagnosticSign" .. type
    vim.fn.sign_define(h1, { text = icon, texth1 = h1, num1 = "" })
  end

  -- lua
  lspconfig.lua_ls.setup({
    capabilities = capabilities,
    on_attach = on_attach,
    settings = {
      Lua = {
        diagnostics = {
          globals = { "vim" }
        },
        workspace = {
          -- Make language server aware of runtime files
          library = {
            [vim.fn.expand("$VIMRUNTIME/lua")] = true,
            [vim.fn.stdpath("config") .. "/lua"] = true
          }
        }
      }
    }
  })

  -- rust
  lspconfig.rust_analyzer.setup({
    on_attach = on_attach,
    capabilities = capabilities,
    settings = {
      ["rust-analyzer"] = {
        imports = {
          granularity = {
            group = "module",
          },
          prefix = "self"
        },
        cargo = {
          buildScripts = {
            enable = true
          }
        },
        procMacro = {
          enable = true
        }
      }
    }
  });

  -- cpp
  lspconfig.clangd.setup({
    on_attach = on_attach,
    capabilities = capabilities,
    cmd = { 'clangd' },
    init_options = {
      clangdFileStatus = true,
      clangdSemanticHightlighting = true
    },
    filetypes = {
      "c", "cpp", "objc", "objcpp", "cuda", "proto"
    },
    single_file_support = true,
    root_pattern = {
      ".clangd",
      ".clangd-tidy",
      ".clang-format",
      "compile_commands.json",
      "compile_flags.txt",
      "configure.ac",
      ".git"
    }
  })

  -- typescript
  lspconfig.tsserver.setup({
    on_attach = on_attach,
    capabilities = capabilities,
    filetypes = {
      "typescript", "typescriptreact", "typescript.tsx"
    },
    cmd = {
      "typescript-language-server", "--stdio"
    },
    root_dir = lspconfig.util.root_pattern("package.json", "tsconfig", ".git")
  })

  local luacheck = require("efmls-configs.linters.luacheck")
  local stylua = require("efmls-configs.formatters.stylua")
  local cpplint = require("efmls-configs.linters.cpplint")
  local clang_format = require("efmls-configs.formatters.clang_format")
  local eslint_d = require("efmls-configs.linters.eslint_d")
  local prettier_d = require("efmls-configs.formatters.prettier_d")

  -- configure efm server (general purpose language server)
  lspconfig.efm.setup({
    filetypes = {
      "lua", "c", "cpp", "objc", "objcpp", "cuda", "proto", "typescript"
    },
    init_options = {
      documentFormatting = true,
      documentRangeFormatting = true,
      hover = true,
      documentSymbol = true,
      codeAction = true,
      completion = true
    },
    settings = {
      languages = {
        lua = { luacheck, stylua },
        cpp = { cpplint, clang_format },
        typescript = { eslint_d, prettier_d },
      }
    }
  })
end

return {
  "neovim/nvim-lspconfig",
  config  = config,
  lazy = false,
  dependencies = {
    "windwp/nvim-autopairs",
    "williamboman/mason.nvim",
    "creativenull/efmls-configs-nvim",
    "hrsh7th/nvim-cmp",
    "hrsh7th/cmp-buffer",
    "hrsh7th/cmp-nvim-lsp",
    "folke/neoconf.nvim",
  }
}
