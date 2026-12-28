# nvim 配置说明（LazyVim）

- 入口 `init.lua`：加载 `config.lazy`，附加 fcitx5 中文输入法状态自动切换（InsertLeave 关闭、InsertEnter 恢复、VimEnter 关闭）。
- `lua/config/options.lua`：`pumblend=0`、`winblend=0`（弹窗不透明）。
- `lua/plugins/colorscheme.lua`：tokyonight `style="day"` 浅色透明主题。通过 `on_colors` 覆盖反转后的粉彩配色为高对比鲜明色（fg `#0f1115`、红 `#d1242f`、蓝 `#0969da`、绿 `#1a7f37`、紫 `#8250df` 等）；`on_highlights` 让 Comment/Keyword/Function 加粗，并把 Cursor/lCursor/TermCursor 设为蓝色（bg `#0969da`、fg `#ffffff`、去 reverse）。修改此处可调字体颜色。
- `lua/plugins/clangd.lua`：C/C++ LSP 配置；`lazyvim.json` 启用了 `lazyvim.plugins.extras.lang.clangd`。
- `lua/plugins/terminal.lua`：Snacks 终端默认 shell 设为 `/usr/sbin/fish`（nvim 从环境继承的 `$SHELL` 是 bash，kitty 的 shell fish 不会传给 nvim；`<C-/>`、`<leader>ft/fT` 都走 Snacks.terminal）。
- 其他插件配置在 `lua/plugins/`；插件本体在 `~/.local/share/nvim/lazy/`。
- 调试高亮可用：`nvim --headless "+lua print(vim.inspect(vim.api.nvim_get_hl(0,{name='Keyword'})))"`；注意 Lua 中 `Function` 是关键字，需写 `hl["Function"]`。
- `lua/plugins/render-markdown.lua`：Markdown 渲染（配置来自 WindVim；render-markdown.nvim，标题图标/全宽代码块/复选框；`<leader>um` Snacks.toggle 开关；ft 仅 markdown/markdown.mdx）。
- `lua/plugins/markdown.lua`：清空 nvim-lint 的 markdown/markdown.mdx linter（不再禁用 treesitter/conceal）。
- `lua/windvim/logo.lua`：WindVim 封面动态 W Logo（纯文本 3D 渲染 + 气流），改为本地浅色调色板（tokyonight day 高对比色），适配本机 kitty 110x26（nvim 窗口 24 行）：frame 去掉 art 与字标间空行、MIN 高 25、section 无 padding。
- `lua/plugins/dashboard.lua`：Snacks 启动页（取自 WindVim），中文快捷键（去掉原 WindVim Manager），startup 文案「⚡ WindVim 已加载」，含 WindVim 对 dashboard D.size/D.update/游标的小补丁。
- `lua/plugins/i18n.lua` + `local-plugins/lazyvim-i18n.nvim/`：离线中英汉化层（默认 zh_CN；`<leader>uH` / `:LazyVimLanguage` 切换；状态文件 `stdpath("state")/lazyvim-i18n/locale`）；修改插件配置需保留 opts.locale。

## 修改记录
- 2026-12-25 | 接入 GitHub 仓库 | 本地 `~/.config/nvim` 已 git init（main），remote origin=git@github.com:URkakaa/nvim.git，以当前本地配置覆盖旧远端提交（旧 yazi/toggleterm/colorizer/leetcode/render-markdown 仍在历史 277d73e），已推送 4ccc481；~/.ssh/config 新增 `Host github.com` → ssh.github.com:443（GitHub 22 端口被墙）；注意旧提交含 leetcode session cookie 且仓库公开，建议轮换
- 2026-12-25 | 关闭 markdown 拼写波浪线 | `lua/config/autocmds.lua` 末尾新增 FileType autocmd，对 markdown 等设 `vim.opt_local.spell=false`（原因：LazyVim lazyvim_wrap_spell 给 markdown 开 spell=en，中文/技术词被 SpellBad undercurl 标红色波浪线）；验证 headless 打开 md：spell=false。无 git 仓库未提交
- 2026-12-23 | 关闭 markdown treesitter 渲染与 conceal | 新增 `lua/plugins/markdown.lua`；验证：md 缓冲区 `conceallevel=0`、`vim.treesitter.highlighter.active[buf]==nil`，打开/退出 `AGENTS.md` 后 `~/.local/state/nvim/logs/nvim.log` 无新增 ERR；无 git 仓库未提交
- 2026-12-24 | 终端字体大小快捷键 | `lua/config/keymaps.lua` 末尾新增：Alt+= 放大 0.5、Alt+- 缩小 0.5、Alt+0 重置 15.0，Ctrl+滚轮上下同样(仅 n/v)，模式 n/v/i/t，范围 9~30；通过 `vim.system({"kitty","@","--to",$KITTY_LISTEN_ON,"set-font-size",...})` 调 kitty 字体（依赖 kitty.conf `allow_remote_control socket-only` + `listen_on unix:/tmp/kitty-{kitty_pid}`）。若 $KITTY_LISTEN_ON 缺失会通知提示重启 kitty。已用 headless+doautocmd User VeryLazy 验证映射存在，另用临时 kitty 实例验证 `set-font-size` 返回 0。无 git 仓库未提交
- 2026-12-24 | 字体切换不弹通知 | `lua/config/keymaps.lua` 删除 `set_kitty_font_size` 里的 `vim.notify("kitty 字体大小: ...")`，只保留未启用远程控制时的 WARN 提示
- 2026-12-24 | 退出后仍可调字体 | 字体快捷键改在 `~/.config/kitty/kitty.conf` 用 kitty 原生 `change_font_size`（alt+equal/minus/0、ctrl+wheel_up/down），nvim 里的映射被 kitty 拦截不再执行，保留未删
- 2026-12-24 | 字号默认 15->18 | kitty.conf `font_size 18.0`，`alt+0` 改为 `change_font_size all 0`（按配置默认）；`lua/config/keymaps.lua` default_font_size 18.0
- 2026-12-25 | 编写 README | `README.md` 从 LazyVim 模板改为本配置的人读说明（特性/目录/使用/依赖）；已提交

- 2026-12-27 | 动态 Logo 由 WindVim「W」改为单字母「K」（几分后从「Kakaa」精简为单 K）：`lua/windvim/logo.lua` 中用可视化笔画集合渲染（K 竖+上臂+下臂，字母内相对坐标建笔画、构建时映射到全局并居中，LETTER=1.5），渲染管径 RADIUS=0.045、笔画细分 24；下方字标与回退标题为「K」（`lua/windvim/logo.lua`、`lua/plugins/dashboard.lua`）。验证：headless 渲染各帧可见 K 竖+双臂清晰、粒子环绕与 3D 旋转正常。
- 2026-12-27 | 借鉴 WindVim（https://github.com/tingfeng347/windvim）：① 新增 `lua/windvim/logo.lua` 与 `lua/plugins/dashboard.lua`，启动页用 WindVim 动态 W Logo（44 色阶 3D 阴影 + 环绕气流粒子 + 字标），按本机 110x26 kitty（nvim 24 行）压缩到 14 行 logo + 9 行中文菜单 + 1 行启动统计；② 整目录复制 `local-plugins/lazyvim-i18n.nvim` 并加 `lua/plugins/i18n.lua`（zh_CN 默认，`<leader>uH` 切换）；③ 新增 `render-markdown.nvim` 插件（Lazy install 已装，lazy-lock 增加 980585a）与 `lua/plugins/render-markdown.lua` 配置，重写 `lua/plugins/markdown.lua` 为仅关 lint（删除原禁用 treesitter/conceal 的逻辑），恢复 md 高亮，`<leader>um` 开关；④ 其余主题/键位/clangd/options 未动。验证：headless 打开 README.md 得 conceal=3、render-markdown 已加载、`<leader>um` 映射存在；kitty 临时窗口截图确认 logo 动画、中文菜单、启动统计与 markdown 渲染显示正常；日志无新增 ERR。

- 2026-12-27 | 蓝色光标 | `lua/plugins/colorscheme.lua` 的 `on_highlights` 新增 Cursor/lCursor/TermCursor = { fg="#ffffff", bg="#0969da", reverse=false }（原默认 reverse 为深色块）；同时 `~/.config/kitty/beige-frost.conf` 的 cursor 改为 `#0969da`、cursor_text_color `#ffffff` 并 SIGUSR1 重载 kitty。其余不变。

- 2026-12-27 | `<C-/>` 终端默认 fish | 原因：系统用户 shell 是 bash（/etc/passwd 与 $SHELL 均为 /usr/bin/bash），kitty.conf 的 `shell fish` 只作用于 kitty 自身；LazyVim `<C-/>` 调用 `Snacks.terminal.focus()`，Snacks 终端默认取 `vim.o.shell`（bash）。新增 `lua/plugins/terminal.lua` 给 snacks.nvim opts 设置 `terminal.shell = "/usr/sbin/fish"`。验证：headless 启动 Snacks.terminal 后 buf 名为 `term:///tmp//<pid>:/usr/sbin/fish`，缓冲区出现 fish + starship 提示符。
- 2026-12-28 | Markdown 关闭“直接渲染”，只留彩色高亮：`lua/plugins/render-markdown.lua` 的 opts 加 `enabled = false`（`<leader>um` 仍可临时开启）；`lua/plugins/markdown.lua` 新增 FileType autocmd（markdown/markdown.mdx/quarto/rmd）设 `conceallevel=0`、`concealcursor=""`，不再隐藏 `**`/`` ` `` 等标记。验证 headless 打开 README.md：conceallevel=0、render-markdown get()=false、treesitter 高亮激活（@markup.heading/@markup.strong 高亮组存在）。
- 2026-12-28 | Markdown 去背景色块：`lua/plugins/colorscheme.lua` 的 on_highlights 新增 `@markup.raw.markdown_inline = { fg="#0969da", bg="NONE" }`（tokyonight 默认给它 `c.terminal_black`=#3b4252 深色背景，浅色主题下行内代码变成深色块）以及 `RenderMarkdownCode`、`RenderMarkdownH1..H8Bg` 全部 `bg="NONE"`。验证 headless：inline fg=0969da/bg=NONE，所有 RenderMarkdown 组无背景。
