-- 关闭 markdown 的 treesitter 渲染（强调标记 conceal 后渲染怪异 + conceal_line 英文报错）：
-- 1) 对 markdown / markdown_inline 关闭 treesitter 高亮、缩进、折叠
-- 2) Neovim 0.13 内置 ftplugin/markdown.lua 会无条件调用 vim.treesitter.start()，需在 FileType 后手动 stop
-- 3) markdown 缓冲区强制关闭 conceal（不走 conceal 就不会触发隐藏标记/报错）
local function disable_md_ts(args)
  vim.wo.conceallevel = 0
  vim.wo.concealcursor = ""
  vim.treesitter.stop(args.buf)
  -- 兜底：等其它 FileType autocmd（含内置 ftplugin、LazyVim）执行完再停一次
  vim.schedule(function()
    if vim.api.nvim_buf_is_valid(args.buf) then
      vim.treesitter.stop(args.buf)
    end
  end)
end

return {
  {
    "nvim-treesitter/nvim-treesitter",
    opts = {
      highlight = { disable = { "markdown", "markdown_inline" } },
      indent = { disable = { "markdown", "markdown_inline" } },
      folds = { disable = { "markdown", "markdown_inline" } },
    },
  },
  {
    "LazyVim/LazyVim",
    init = function()
      -- 即使走 Vim 内置 markdown 语法也不做 conceal
      vim.g.markdown_syntax_conceal = 0
      vim.api.nvim_create_autocmd("FileType", {
        group = vim.api.nvim_create_augroup("custom_md_no_ts", { clear = true }),
        pattern = { "markdown", "markdown.mdx", "quarto", "rmd" },
        callback = disable_md_ts,
      })
    end,
  },
}
