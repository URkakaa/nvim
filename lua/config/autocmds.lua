-- Autocmds are automatically loaded on the VeryLazy event
-- Default autocmds that are always set: https://github.com/LazyVim/LazyVim/blob/main/lua/lazyvim/config/autocmds.lua
--
-- Add any additional autocmds here
-- with `vim.api.nvim_create_autocmd`
--
-- Or remove existing autocmds by their group name (which is prefixed with `lazyvim_` for the defaults)
-- e.g. vim.api.nvim_del_augroup_by_name("lazyvim_wrap_spell")

-- 透明背景：每次加载配色方案后，清除常用 UI 的背景色
vim.api.nvim_create_autocmd("ColorScheme", {
  group = vim.api.nvim_create_augroup("custom_transparent_bg", { clear = true }),
  pattern = "*",
  callback = function()
    local hl = vim.api.nvim_set_hl
    -- 只把 bg 设为 none，保留前景色等其他属性
    local groups = {
      "Normal",
      "NormalNC",
      "EndOfBuffer",
      "NormalFloat",
      "FloatBorder",
      "FloatTitle",
      "SignColumn",
      "LineNr",
      "CursorLineNr",
      "WinBar",
      "WinBarNC",
      "StatusLine",
      "StatusLineNC",
      "MsgArea",
      "TelescopeNormal",
      "TelescopeBorder",
      "WhichFloat",
      "Pmenu",
      "PmenuSbar",
      "PmenuThumb",
    }
    for _, name in ipairs(groups) do
      hl(0, name, { bg = "none" })
    end
  end,
})

-- 关闭 markdown 类缓冲区的拼写检查（LazyVim 的 lazyvim_wrap_spell 会对 markdown 打开 spell，
-- 中文与技术词被标成 SpellBad 红色波浪线，很碍眼）
vim.api.nvim_create_autocmd("FileType", {
  group = vim.api.nvim_create_augroup("custom_md_no_spell", { clear = true }),
  pattern = { "markdown", "markdown.mdx", "quarto", "rmd" },
  callback = function()
    vim.opt_local.spell = false
  end,
})
