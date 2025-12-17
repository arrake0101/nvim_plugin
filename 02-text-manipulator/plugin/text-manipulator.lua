-- 自动加载 Text Manipulator 插件

if vim.g.loaded_text_manipulator then
  return
end

vim.g.loaded_text_manipulator = true

require('text-manipulator').setup()
