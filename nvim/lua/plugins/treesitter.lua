
return {
  {
    "nvim-treesitter/nvim-treesitter",
    branch = "main",
    lazy = false,
    build = ":TSUpdate",

    config = function()
      local treesitter = require("nvim-treesitter")

      -- Install parsers for these languages
      treesitter.install({
        "lua",
        "python",
        "javascript",
        "typescript",
        "c",
        "cpp",
        "rust",
        "json",
        "bash",
        "html",
        "css",
      })

      -- Enable Tree-sitter highlighting
      vim.api.nvim_create_autocmd("FileType", {
        pattern = {
          "lua",
          "python",
          "javascript",
          "typescript",
          "c",
          "cpp",
          "rust",
          "json",
          "sh",
          "html",
          "css",
        },
        callback = function()
          vim.treesitter.start()
        end,
      })
    end,
  },
}

