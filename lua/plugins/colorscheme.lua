-- 自动跟随系统深色/浅色：
--   浅色 = tokyonight day  （白底高对比、鲜明配色，配浅色 kitty）
--   深色 = tokyonight night（深底高对比，配深色 kitty）
local M = {}

local function read_file(path)
  local f = io.open(vim.fn.expand(path), "r")
  if not f then
    return nil
  end
  local data = f:read("*a")
  f:close()
  return data
end

-- 与 kitty 的 theme-sync.sh 判定规则一致：
-- KDE kdeglobals ColorScheme 含 Dark / gsettings color-scheme=prefer-dark / GTK prefer-dark=true 任一成立即深色
function M.detect_dark()
  local ok, scheme = pcall(vim.fn.system, { "gsettings", "get", "org.gnome.desktop.interface", "color-scheme" })
  if ok and type(scheme) == "string" and scheme:match("prefer%-dark") then
    return true
  end
  local kde = read_file("~/.config/kdeglobals")
  if kde then
    local line = kde:match("\nColorScheme=([^\n]+)") or kde:match("^ColorScheme=([^\n]+)")
    if line and line:lower():match("dark") then
      return true
    end
  end
  for _, path in ipairs({ "~/.config/gtk-3.0/settings.ini", "~/.config/gtk-4.0/settings.ini" }) do
    local gtk = read_file(path)
    if gtk and gtk:match("gtk%-application%-prefer%-dark%-theme=true") then
      return true
    end
  end
  return false
end

function M.apply(dark)
  vim.o.background = dark and "dark" or "light"
  require("tokyonight").load({ style = dark and "night" or "day" })
  vim.api.nvim_exec_autocmds("ColorScheme", { pattern = "tokyonight" })
end

function M.opts()
  local dark = M.detect_dark()
  vim.o.background = dark and "dark" or "light"
  return {
    style = dark and "night" or "day", -- 深色 night / 浅色 day
    transparent = true, -- 主背景透明
    styles = {
      sidebars = "transparent", -- 侧边栏透明
      floats = "transparent", -- 浮动窗口透明
    },
    on_colors = function(c)
      if vim.o.background == "dark" then
        -- 深色（night）高对比调色板
        c.fg = "#e6e2da"
        c.fg_dark = "#b8bcc6"
        c.fg_sidebar = "#b8bcc6"
        c.comment = "#8b93a3"
        c.dark3 = "#9aa3b2"
        c.dark5 = "#8b93a3"
        c.terminal_black = "#2a2f3a"

        c.red = "#ff6b6b"
        c.red1 = "#ff8585"
        c.orange = "#ff9e64"
        c.yellow = "#f2cc60"
        c.green = "#5ecf7c"
        c.green1 = "#2bb8c4"
        c.green2 = "#59d6e0"
        c.teal = "#2bb8c4"
        c.cyan = "#59d6e0"
        c.blue = "#58a6ff"
        c.blue1 = "#79b8ff"
        c.blue2 = "#58a6ff"
        c.blue5 = "#58a6ff"
        c.blue6 = "#58a6ff"
        c.blue7 = "#7aa2f7"
        c.purple = "#c58af9"
        c.magenta = "#d98ad9"
        c.magenta2 = "#ff6b9d"
      else
        -- 浅色（day）覆盖反转后偏粉彩的配色，改为白底高对比鲜明色
        c.fg = "#0f1115"
        c.fg_dark = "#2f3542"
        c.fg_sidebar = "#2f3542"
        c.comment = "#5a6373"
        c.dark3 = "#4a5160"
        c.dark5 = "#5a6373"
        c.terminal_black = "#3b4252"

        c.red = "#d1242f"
        c.red1 = "#c41a1a"
        c.orange = "#bc4c00"
        c.yellow = "#8f5e00"
        c.green = "#1a7f37"
        c.green1 = "#116a5c"
        c.green2 = "#0f766e"
        c.teal = "#0d9488"
        c.cyan = "#0b7285"
        c.blue = "#0969da"
        c.blue1 = "#0e7490"
        c.blue2 = "#0b7285"
        c.blue5 = "#0e7490"
        c.blue6 = "#155e75"
        c.blue7 = "#2b4c7e"
        c.purple = "#8250df"
        c.magenta = "#bf3989"
        c.magenta2 = "#d6336c"
      end
    end,
    on_highlights = function(hl)
      if vim.o.background == "dark" then
        hl.Comment = { fg = "#8b93a3", bold = true, italic = false }
        hl.Keyword = { fg = "#ff8585", bold = true }
        hl["Function"] = { fg = "#58a6ff", bold = true }
        hl["@markup.raw.markdown_inline"] = { fg = "#79b8ff", bg = "NONE" }
      else
        hl.Comment = { fg = "#5a6373", bold = true, italic = false }
        hl.Keyword = { fg = "#c41a1a", bold = true }
        hl["Function"] = { fg = "#0969da", bold = true }
        -- 行内代码（`code`）去掉 tokyonight 默认的 terminal_black 背景色块，只保留字色
        hl["@markup.raw.markdown_inline"] = { fg = "#0969da", bg = "NONE" }
      end
      -- 蓝色输入光标（普通/插入/终端模式统一）
      hl.Cursor = { fg = "#ffffff", bg = "#0969da", reverse = false }
      hl.lCursor = { fg = "#ffffff", bg = "#0969da", reverse = false }
      hl.TermCursor = { fg = "#ffffff", bg = "#0969da", reverse = false }
      -- render-markdown 的代码块/标题块背景也去掉（即使临时 <leader>um 开启也只有字色）
      hl.RenderMarkdownCode = { bg = "NONE" }
      for i = 1, 8 do
        hl["RenderMarkdownH" .. i .. "Bg"] = { bg = "NONE" }
      end
    end,
  }
end

-- 每 3 秒轮询系统明暗（与 kitty 一致），变化时原地切换配色，不重启 nvim
local function start_watch()
  if M._timer then
    return
  end
  M._timer = vim.uv.new_timer()
  M._timer:start(2500, 3000, function()
    vim.schedule(function()
      local dark = M.detect_dark()
      if dark ~= (vim.o.background == "dark") then
        M.apply(dark)
      end
    end)
  end)
end

if not vim.g.kakaa_theme_watch then
  vim.g.kakaa_theme_watch = true
  local group = vim.api.nvim_create_augroup("KakaaThemeWatch", { clear = true })
  vim.api.nvim_create_autocmd("VimEnter", {
    group = group,
    once = true,
    callback = function()
      start_watch()
    end,
  })
  -- VimEnter 之后才进入事件循环；再排一次调度以兼容 spec 在启动晚期才 require 的情况
  vim.schedule(start_watch)
end

return {
  {
    "folke/tokyonight.nvim",
    opts = M.opts,
  },
  -- 让 LazyVim 使用 tokyonight 作为默认配色
  {
    "LazyVim/LazyVim",
    opts = {
      colorscheme = "tokyonight",
    },
  },
}
