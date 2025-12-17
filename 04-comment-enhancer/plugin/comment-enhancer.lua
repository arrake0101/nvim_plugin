-- 自动加载 Comment Enhancer 插件

if vim.g.loaded_comment_enhancer then
  return
end

vim.g.loaded_comment_enhancer = true

require('comment-enhancer').setup()
