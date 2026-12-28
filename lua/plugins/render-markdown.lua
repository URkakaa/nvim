-- Markdown 渲染增强（配置取自 WindVim）
return {
  {
    "MeanderingProgrammer/render-markdown.nvim",
    ft = { "markdown", "markdown.mdx" },
    dependencies = { "nvim-treesitter/nvim-treesitter", "echasnovski/mini.icons" },
    opts = {
      -- 默认关闭“直接渲染”（标题图标/表格/复选框/全宽代码块等虚拟文本），
      -- Markdown 只保留 treesitter 彩色语法高亮；需要时用 <leader>um 临时开启。
      enabled = false,
      -- Match the separate nvim configuration: render in normal, command, and
      -- terminal modes, and reveal Markdown syntax while it is being edited.
      max_file_size = 2.0,
      debounce = 100,
      render_modes = { "n", "c", "t" },
      anti_conceal = { enabled = true },
      log_level = "error",
      -- The active scheme controls the RenderMarkdownH*Bg groups.
      heading = {
        enabled = true,
        atx = true,
        setext = true,
        -- nvim leaves these signs enabled; they are the left-gutter labels
        -- beside headings in the reference screenshot.
        sign = true,
        icons = { "󰲡 ", "󰲣 ", "󰲥 ", "󰲧 ", "󰲩 ", "󰲫 " },
        position = "inline",
        width = "block",
        foregrounds = {
          "RenderMarkdownH1",
          "RenderMarkdownH2",
          "RenderMarkdownH3",
          "RenderMarkdownH4",
          "RenderMarkdownH5",
          "RenderMarkdownH6",
        },
        border = false,
      },
      -- Render code in a full-width block without adding an opaque surface.
      code = {
        sign = true,
        style = "full",
        width = "full",
        right_pad = 0,
      },
      checkbox = {
        enabled = true,
      },
    },
    config = function(_, opts)
      require("render-markdown").setup(opts)
      Snacks.toggle({
        name = "Render Markdown",
        get = require("render-markdown").get,
        set = require("render-markdown").set,
      }):map("<leader>um")
    end,
  },
}
