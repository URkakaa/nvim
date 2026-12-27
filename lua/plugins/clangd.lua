-- 使用系统已安装的 clangd，避免 Mason 重复下载旧版本
return {
  {
    "neovim/nvim-lspconfig",
    opts = {
      servers = {
        clangd = {
          mason = false,
          -- clangd 23 起 --function-arg-placeholders 必须带值（旧的无值写法会报 invalid）
          cmd = {
            "clangd",
            "--background-index",
            "--clang-tidy",
            "--header-insertion=iwyu",
            "--completion-style=detailed",
            "--function-arg-placeholders=true",
            "--fallback-style=llvm",
          },
          root_markers = {
            ".clangd",
            ".clang-tidy",
            ".clang-format",
            "compile_commands.json",
            "compile_flags.txt",
            "configure.ac",
            "configure.in",
            "config.h.in",
            "Makefile",
            "meson.build",
            "meson_options.txt",
            "build.ninja",
            ".git",
          },
        },
      },
    },
  },
}
