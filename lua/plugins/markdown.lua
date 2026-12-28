return {
  {
    "mfussenegger/nvim-lint",
    opts = function(_, opts)
      opts.linters_by_ft = opts.linters_by_ft or {}
      -- LazyVim's Markdown extra enables markdownlint-cli2 by default.
      -- Keep Markdown LSP/navigation, but do not show style-rule diagnostics
      -- such as MD041 in the editor.
      opts.linters_by_ft.markdown = {}
      opts.linters_by_ft["markdown.mdx"] = {}
    end,
  },
  -- Markdown 只看彩色语法高亮，不隐藏/替换任何标记（conceal 关掉）
  {
    "nvim-treesitter/nvim-treesitter",
    init = function()
      vim.api.nvim_create_autocmd("FileType", {
        pattern = { "markdown", "markdown.mdx", "quarto", "rmd" },
        callback = function()
          vim.opt_local.conceallevel = 0
          vim.opt_local.concealcursor = ""
        end,
      })
    end,
  },
}
