return {
    "mason-org/mason.nvim",

    dependencies = {
        "mason-org/mason-lspconfig.nvim",
        "WhoIsSethDaniel/mason-tool-installer.nvim",
        "neovim/nvim-lspconfig",
    },

    config = function()
        require("mason").setup({
            ui = {
                icons = {
                    package_installed = "✓",
                    package_pending = "➜",
                    package_uninstalled = "✗",
                },
            },
        })

        require("mason-lspconfig").setup({
            ensure_installed = {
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
            },

            -- We enable the servers ourselves in lspconfig.lua
            automatic_enable = false,
        })

        require("mason-tool-installer").setup({
            ensure_installed = {
                "prettier",
                "stylua",
                "eslint_d",
                "mypy",
            },
        })
    end,
}
