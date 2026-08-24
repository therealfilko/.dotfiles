return {
    "neovim/nvim-lspconfig",
    event = { "BufReadPre", "BufNewFile" },

    dependencies = {
        "hrsh7th/cmp-nvim-lsp",
        { "antosha417/nvim-lsp-file-operations", config = true },
    },

    config = function()
        local cmp_nvim_lsp = require("cmp_nvim_lsp")

        local on_attach = function(_, bufnr)
            local keymap = vim.keymap

            local function map(mode, lhs, rhs, desc)
                keymap.set(mode, lhs, rhs, {
                    buffer = bufnr,
                    noremap = true,
                    silent = true,
                    desc = desc,
                })
            end

            map("n", "gR", "<cmd>Telescope lsp_references<CR>", "Show LSP references")
            map("n", "gD", vim.lsp.buf.declaration, "Go to declaration")
            map("n", "gd", "<cmd>Telescope lsp_definitions<CR>", "Show LSP definitions")
            map("n", "gi", "<cmd>Telescope lsp_implementations<CR>", "Show LSP implementations")
            map("n", "gt", "<cmd>Telescope lsp_type_definitions<CR>", "Show LSP type definitions")

            map({ "n", "v" }, "<leader>ca", vim.lsp.buf.code_action, "Code actions")
            map("n", "<leader>rn", vim.lsp.buf.rename, "Smart rename")

            map("n", "<leader>D", "<cmd>Telescope diagnostics bufnr=0<CR>", "Show buffer diagnostics")
            map("n", "<leader>d", vim.diagnostic.open_float, "Show line diagnostics")

            map("n", "K", vim.lsp.buf.hover, "Show documentation")

            map("n", "<leader>rs", "<cmd>lsp restart<CR>", "Restart LSP")
        end

        -- nvim-cmp capabilities for every LSP
        local capabilities = cmp_nvim_lsp.default_capabilities()

        -- Default configuration for all LSP servers
        vim.lsp.config("*", {
            capabilities = capabilities,
            on_attach = on_attach,
        })

        -- Diagnostic signs
        local severity = vim.diagnostic.severity

        vim.diagnostic.config({
            signs = {
                text = {
                    [severity.ERROR] = " ",
                    [severity.WARN] = " ",
                    [severity.HINT] = "󰠠 ",
                    [severity.INFO] = " ",
                },

                numhl = {
                    [severity.ERROR] = "DiagnosticSignError",
                    [severity.WARN] = "DiagnosticSignWarn",
                    [severity.HINT] = "DiagnosticSignHint",
                    [severity.INFO] = "DiagnosticSignInfo",
                },
            },
        })

        -- Tailwind CSS specific settings
        vim.lsp.config("tailwindcss", {
            settings = {
                tailwindCSS = {
                    validate = true,

                    lint = {
                        cssConflict = "warning",
                        invalidApply = "error",
                        invalidConfigPath = "error",
                        invalidScreen = "error",
                        invalidTailwindDirective = "error",
                        invalidVariant = "error",
                        recommendedVariantOrder = "warning",
                    },

                    experimental = {
                        classRegex = {
                            'tw`([^`]*)',
                            'tw="([^"]*)',
                            'tw={"([^"}]*)',
                            'tw\\.([^\\s\'"]*)',
                            'tw\\(.*?\\)',
                        },
                    },
                },
            },
        })

        -- Lua specific settings
        vim.lsp.config("lua_ls", {
            settings = {
                Lua = {
                    diagnostics = {
                        globals = { "vim" },
                    },

                    workspace = {
                        library = {
                            [vim.fn.expand("$VIMRUNTIME/lua")] = true,
                            [vim.fn.stdpath("config") .. "/lua"] = true,
                        },
                    },
                },
            },
        })

        -- Enable LSP servers
        local servers = {
            "html",
            "gopls",
            "clangd",
            "ts_ls",
            "pyright",
            "ruff",
            "cssls",
            "marksman",
            "templ",
            "tailwindcss",
            "lua_ls",
            "docker_language_server",
        }

        for _, server in ipairs(servers) do
            vim.lsp.enable(server)
        end
    end,
}
