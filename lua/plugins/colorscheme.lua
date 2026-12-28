-- 白色(浅色)透明背景主题配置：高对比、鲜明的字体颜色
return {
  -- tokyonight 的 day 风格 = 白色浅色主题
  {
    "folke/tokyonight.nvim",
    opts = {
      style = "day", -- 浅色(白色)风格
      transparent = true, -- 主背景透明
      styles = {
        sidebars = "transparent", -- 侧边栏透明
        floats = "transparent", -- 浮动窗口透明
      },
      -- 覆盖 day(反转后偏粉彩) 的配色，改为白底高对比鲜明色
      on_colors = function(c)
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
            end,
      on_highlights = function(hl)
        hl.Comment = { fg = "#5a6373", bold = true, italic = false }
        hl.Keyword = { fg = "#c41a1a", bold = true }
        hl["Function"] = { fg = "#0969da", bold = true }
        -- 蓝色输入光标（普通/插入/终端模式统一）
        hl.Cursor = { fg = "#ffffff", bg = "#0969da", reverse = false }
        hl.lCursor = { fg = "#ffffff", bg = "#0969da", reverse = false }
        hl.TermCursor = { fg = "#ffffff", bg = "#0969da", reverse = false }
        -- 行内代码（`code`）去掉 tokyonight 默认的 terminal_black 背景色块，只保留字色
        hl["@markup.raw.markdown_inline"] = { fg = "#0969da", bg = "NONE" }
        -- render-markdown 的代码块/标题块背景也去掉（即使临时 <leader>um 开启也只有字色）
        hl.RenderMarkdownCode = { bg = "NONE" }
        for i = 1, 8 do
          hl["RenderMarkdownH" .. i .. "Bg"] = { bg = "NONE" }
        end
      end,
    },
  },
  -- 让 LazyVim 使用 tokyonight 作为默认配色
  {
    "LazyVim/LazyVim",
    opts = {
      colorscheme = "tokyonight",
    },
  },
}
