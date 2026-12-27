-- 终端默认使用 fish（nvim 继承的 $SHELL 是 bash，kitty 里配置的 fish 不会传给 nvim）
return {
  {
    "folke/snacks.nvim",
    opts = {
      terminal = {
        shell = "/usr/sbin/fish",
      },
    },
  },
}
