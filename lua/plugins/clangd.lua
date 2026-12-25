-- 使用系统已安装的 clangd，避免 Mason 重复下载旧版本
return {
  {
    "neovim/nvim-lspconfig",
    opts = {
      servers = {
        clangd = {
          mason = false,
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
