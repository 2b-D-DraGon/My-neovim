-- bootstrap lazy.nvim, LazyVim and your plugins
require("config.lazy")


-- 禁用保存时自动格式化
vim.g.autoformat = false

-- 设置ne0vide 字体
vim.o.guifont = "Hack Nerd Font Mono:h20"

-- 启用系统剪贴板集成
vim.opt.clipboard = vim.opt.clipboard + "unnamedplus"

-- 仅在 Neovide 中生效
if vim.g.neovide then
  -- 禁用全屏模式（避免覆盖菜单栏和 Dock）
  vim.g.neovide_fullscreen = false

  -- 启用启动时最大化（macOS 专用行为，会保留系统栏）
  vim.g.neovide_start_maximized = true

  -- 可选：调整窗口内边距（避免内容紧贴边缘）
  vim.g.neovide_padding_top = 10
  vim.g.neovide_padding_bottom = 10
  vim.g.neovide_padding_left = 10
  vim.g.neovide_padding_right = 10

  -- 禁用窗口大小记忆（确保每次启动都按最大化设置）
  vim.g.neovide_remember_window_size = true
  -- 设置窗口透明度（0.0 完全透明，1.0 完全不透明）
  vim.g.neovide_opacity = 0.6 -- 推荐值 0.9-0.95，保留一点背景便于阅读

  -- 浮动窗口不透明度
  vim.g.neovide_floating_opacity = 0.8

  -- 窗口标题栏显示的文本
  vim.g.neovide_title = "Neovide Editor"
end

