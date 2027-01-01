-- Keymaps are automatically loaded on the VeryLazy event
-- Default keymaps that are always set: https://github.com/LazyVim/LazyVim/blob/main/lua/lazyvim/config/keymaps.lua
-- Add any additional keymaps here

-- kitty 字体大小调节：Alt+= 放大 / Alt+- 缩小 / Alt+0 重置，或 Ctrl+滚轮
local kitty_sock = vim.env.KITTY_LISTEN_ON
local default_font_size = 18.0
local font_step, font_min, font_max = 0.5, 9.0, 30.0

local function set_kitty_font_size(delta, absolute)
  if not kitty_sock or kitty_sock == "" then
    vim.notify(
      "kitty 远程控制未启用：需在 kitty.conf 设置 allow_remote_control socket-only 与 listen_on，并重启 kitty",
      vim.log.levels.WARN
    )
    return
  end
  local cur = vim.g.kitty_font_size or default_font_size
  local new = absolute and delta or (cur + delta)
  new = math.max(font_min, math.min(font_max, new))
  new = math.floor(new * 2 + 0.5) / 2
  vim.g.kitty_font_size = new
  vim.system({ "kitty", "@", "--to", kitty_sock, "set-font-size", string.format("%.1f", new) }, { text = true })
end

local font_modes = { "n", "v", "i", "t" }
vim.keymap.set(font_modes, "<M-=>", function() set_kitty_font_size(font_step) end, { desc = "增大 kitty 字体" })
vim.keymap.set(font_modes, "<M-->", function() set_kitty_font_size(-font_step) end, { desc = "减小 kitty 字体" })
vim.keymap.set(font_modes, "<M-0>", function() set_kitty_font_size(default_font_size, true) end, { desc = "重置 kitty 字体大小" })
vim.keymap.set({ "n", "v" }, "<C-ScrollWheelUp>", function() set_kitty_font_size(font_step) end, { desc = "增大 kitty 字体" })
vim.keymap.set({ "n", "v" }, "<C-ScrollWheelDown>", function() set_kitty_font_size(-font_step) end, { desc = "减小 kitty 字体" })

-- 插入模式下同时按 j k（jk 或 kj，需在 timeoutlen=300ms 内）等同于 Esc
vim.keymap.set("i", "jk", "<Esc>", { desc = "退出插入模式 (jk)" })
vim.keymap.set("i", "kj", "<Esc>", { desc = "退出插入模式 (kj)" })
