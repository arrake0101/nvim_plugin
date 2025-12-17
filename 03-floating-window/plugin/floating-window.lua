-- 自动加载 Floating Window 插件

if vim.g.loaded_floating_window then
  return
end

vim.g.loaded_floating_window = true

require('floating-window').setup()
