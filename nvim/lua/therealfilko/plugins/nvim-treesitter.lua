return {
  {
    "nvim-treesitter/nvim-treesitter",

    lazy = false,
    build = ":TSUpdate",

    dependencies = {
      "windwp/nvim-ts-autotag",
    },

    config = function()
      local treesitter = require("nvim-treesitter")

      treesitter.install({
        "json",
        "go",
        "javascript",
        "typescript",
        "tsx",
        "yaml",
        "html",
        "css",
        "prisma",
        "markdown",
        "markdown_inline",
        "svelte",
        "graphql",
        "bash",
        "templ",
        "lua",
        "vim",
        "dockerfile",
        "gitignore",
        "query",
      })

      vim.api.nvim_create_autocmd("FileType", {
        callback = function(args)
          local ok = pcall(vim.treesitter.start, args.buf)

          if ok then
            vim.bo[args.buf].indentexpr =
              "v:lua.require'nvim-treesitter'.indentexpr()"
          end
        end,
      })

      require("nvim-ts-autotag").setup()
    end,
  },
}
