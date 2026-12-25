# nvim 配置说明（LazyVim）

- 入口 `init.lua`：加载 `config.lazy`，附加 fcitx5 中文输入法状态自动切换（InsertLeave 关闭、InsertEnter 恢复、VimEnter 关闭）。
- `lua/config/options.lua`：`pumblend=0`、`winblend=0`（弹窗不透明）。
- `lua/plugins/colorscheme.lua`：tokyonight `style="day"` 浅色透明主题。通过 `on_colors` 覆盖反转后的粉彩配色为高对比鲜明色（fg `#0f1115`、红 `#d1242f`、蓝 `#0969da`、绿 `#1a7f37`、紫 `#8250df` 等）；`on_highlights` 让 Comment/Keyword/Function 加粗。修改此处可调字体颜色。
- `lua/plugins/clangd.lua`：C/C++ LSP 配置；`lazyvim.json` 启用了 `lazyvim.plugins.extras.lang.clangd`。
- 其他插件配置在 `lua/plugins/`；插件本体在 `~/.local/share/nvim/lazy/`。
- 调试高亮可用：`nvim --headless "+lua print(vim.inspect(vim.api.nvim_get_hl(0,{name='Keyword'})))"`；注意 Lua 中 `Function` 是关键字，需写 `hl["Function"]`。
- `lua/plugins/markdown.lua`：关闭 markdown 的 treesitter 渲染（`highlight/indent/folds.disable` 含 `markdown`、`markdown_inline`），并在 FileType 后 `vim.treesitter.stop()`（Neovim 0.13 内置 `ftplugin/markdown.lua` 会强制 `vim.treesitter.start()`）+ 设 `conceallevel=0`、`g:markdown_syntax_conceal=0`。原因：强调/代码/链接标记被 conceal 后渲染怪异，且 `conceal_line` 装饰器频繁报英文 Lua 错（`attempt to get length of a nil value`）。需临时恢复 md 高亮就删/禁用该文件。

## 修改记录
- 2026-12-25 | 接入 GitHub 仓库 | 本地 `~/.config/nvim` 已 git init（main），remote origin=git@github.com:URkakaa/nvim.git，以当前本地配置覆盖旧远端提交（旧 yazi/toggleterm/colorizer/leetcode/render-markdown 仍在历史 277d73e），已推送 4ccc481；~/.ssh/config 新增 `Host github.com` → ssh.github.com:443（GitHub 22 端口被墙）；注意旧提交含 leetcode session cookie 且仓库公开，建议轮换
- 2026-12-25 | 关闭 markdown 拼写波浪线 | `lua/config/autocmds.lua` 末尾新增 FileType autocmd，对 markdown 等设 `vim.opt_local.spell=false`（原因：LazyVim lazyvim_wrap_spell 给 markdown 开 spell=en，中文/技术词被 SpellBad undercurl 标红色波浪线）；验证 headless 打开 md：spell=false。无 git 仓库未提交
- 2026-12-23 | 关闭 markdown treesitter 渲染与 conceal | 新增 `lua/plugins/markdown.lua`；验证：md 缓冲区 `conceallevel=0`、`vim.treesitter.highlighter.active[buf]==nil`，打开/退出 `AGENTS.md` 后 `~/.local/state/nvim/logs/nvim.log` 无新增 ERR；无 git 仓库未提交
- 2026-12-24 | 终端字体大小快捷键 | `lua/config/keymaps.lua` 末尾新增：Alt+= 放大 0.5、Alt+- 缩小 0.5、Alt+0 重置 15.0，Ctrl+滚轮上下同样(仅 n/v)，模式 n/v/i/t，范围 9~30；通过 `vim.system({"kitty","@","--to",$KITTY_LISTEN_ON,"set-font-size",...})` 调 kitty 字体（依赖 kitty.conf `allow_remote_control socket-only` + `listen_on unix:/tmp/kitty-{kitty_pid}`）。若 $KITTY_LISTEN_ON 缺失会通知提示重启 kitty。已用 headless+doautocmd User VeryLazy 验证映射存在，另用临时 kitty 实例验证 `set-font-size` 返回 0。无 git 仓库未提交
- 2026-12-24 | 字体切换不弹通知 | `lua/config/keymaps.lua` 删除 `set_kitty_font_size` 里的 `vim.notify("kitty 字体大小: ...")`，只保留未启用远程控制时的 WARN 提示
- 2026-12-24 | 退出后仍可调字体 | 字体快捷键改在 `~/.config/kitty/kitty.conf` 用 kitty 原生 `change_font_size`（alt+equal/minus/0、ctrl+wheel_up/down），nvim 里的映射被 kitty 拦截不再执行，保留未删
- 2026-12-24 | 字号默认 15->18 | kitty.conf `font_size 18.0`，`alt+0` 改为 `change_font_size all 0`（按配置默认）；`lua/config/keymaps.lua` default_font_size 18.0
- 2026-12-25 | 编写 README | `README.md` 从 LazyVim 模板改为本配置的人读说明（特性/目录/使用/依赖）；已提交
