# nvim 配置

基于 [LazyVim](https://github.com/LazyVim/LazyVim) 的个人 Neovim 配置（Neovim 0.13，浅色高对比风格）。

## 特性

- **浅色透明主题**：tokyonight `day` 风格，主背景/侧边栏/浮动窗口透明，覆盖为高对比配色（深色文字、鲜明语法色），Comment/Keyword/Function 加粗。
- **中文输入法联动**：插入模式进入时恢复 fcitx5、退出时切回英文，启动时关闭输入法，避免 Normal 模式误触中文。
- **Markdown 干净渲染**：关闭 markdown 的 treesitter 高亮/折叠/缩进与 conceal，关闭拼写检查，不显示红色波浪线。
- **C/C++ 支持**：启用 `lazyvim.plugins.extras.lang.clangd`，直接使用系统 `clangd`（不走 Mason 下载）。
- **弹窗不透明**：`pumblend=0`、`winblend=0`。
- **kitty 字体缩放**：`Alt+=` / `Alt+-` / `Alt+0` 与 `Ctrl+滚轮` 调整 kitty 字号（需 kitty 开启远程控制；当前主要在 kitty 侧用原生快捷键实现）。

## 目录结构

```
init.lua                入口：加载 LazyVim + fcitx5 自动切换
lua/config/
  lazy.lua              lazy.nvim 引导配置
  options.lua           基础选项（pumblend/winblend）
  keymaps.lua           自定义快捷键
  autocmds.lua          自定义自动命令（透明背景、markdown 关闭拼写检查等）
lua/plugins/
  colorscheme.lua       浅色高对比主题
  markdown.lua          markdown treesitter/conceal 处理
  clangd.lua            C/C++ LSP（系统 clangd）
lazy-lock.json          插件版本锁定
lazyvim.json            LazyVim extras 配置
```

`AGENTS.md` 记录了配置细节与修改历史，供后续维护/协作参考。

## 使用

将本目录放到 `~/.config/nvim`（或 symlink 过去），首次启动 Neovim 会自动安装插件：

```bash
git clone git@github.com:URkakaa/nvim.git ~/.config/nvim
nvim
```

依赖：
- Neovim 0.13+
- `git`、`ripgrep`、`fd` 等 LazyVim 常用依赖
- `clangd`（C/C++ LSP，可选）
- fcitx5（输入法自动切换，可选；没有时仅会调用失败，不影响使用）
- kitty 终端（字体缩放功能，可选）

## 备注

- 主题配色在 `lua/plugins/colorscheme.lua` 的 `on_colors` 中调整。
- 需要恢复 markdown 的 treesitter 渲染时，删除/禁用 `lua/plugins/markdown.lua`。
