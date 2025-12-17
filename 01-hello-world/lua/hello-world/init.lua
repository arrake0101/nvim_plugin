-- ============================================================================
-- 示例 1: Hello World 插件
-- ============================================================================
-- 这是最简单的 Neovim 插件示例
-- 学习目标:
--   1. 理解插件的基本结构
--   2. 学习如何创建模块
--   3. 学习如何创建用户命令
--   4. 学习如何在 Neovim 中显示消息
-- ============================================================================

-- 创建一个模块表（这是 Lua 模块的标准做法）
local M = {}

-- 插件的主要功能函数
-- 这个函数会在用户执行命令时被调用
function M.say_hello()
  -- 使用 vim.notify 显示消息
  -- vim.log.levels.INFO 表示这是一条信息级别的消息
  vim.notify("Hello from your first Neovim plugin! 🎉", vim.log.levels.INFO)
  
  -- 也可以使用 print() 函数，它会在命令行显示
  print("欢迎来到 Neovim 插件开发的世界！")
end

-- 显示当前时间的函数
function M.show_time()
  -- os.date() 获取当前时间
  local current_time = os.date("%Y-%m-%d %H:%M:%S")
  vim.notify("当前时间: " .. current_time, vim.log.levels.INFO)
end

-- 显示 Neovim 版本信息
function M.show_version()
  -- vim.version() 返回 Neovim 版本信息
  local version = vim.version()
  local version_str = string.format("Neovim v%d.%d.%d", version.major, version.minor, version.patch)
  vim.notify(version_str, vim.log.levels.INFO)
end

-- setup 函数是很多插件的标准做法
-- 它用于初始化插件和接收用户配置
function M.setup(opts)
  -- opts 是用户传入的配置选项
  -- 我们可以设置默认值
  opts = opts or {}
  
  -- 从配置中读取自定义消息，如果没有则使用默认消息
  local greeting = opts.greeting or "Hello"
  
  -- 创建用户命令 :HelloWorld
  -- 第一个参数: 命令名称
  -- 第二个参数: 命令执行时调用的函数
  -- 第三个参数: 命令的选项（这里是描述）
  vim.api.nvim_create_user_command(
    "HelloWorld",
    M.say_hello,
    { desc = "显示 Hello World 消息" }
  )
  
  -- 创建显示时间的命令
  vim.api.nvim_create_user_command(
    "HelloTime",
    M.show_time,
    { desc = "显示当前时间" }
  )
  
  -- 创建显示版本的命令
  vim.api.nvim_create_user_command(
    "HelloVersion",
    M.show_version,
    { desc = "显示 Neovim 版本" }
  )
  
  -- 如果用户提供了自定义问候语，创建对应的命令
  if opts.greeting then
    vim.api.nvim_create_user_command(
      "HelloCustom",
      function()
        vim.notify(greeting .. " from custom config!", vim.log.levels.INFO)
      end,
      { desc = "显示自定义问候语" }
    )
  end
  
  -- 可选: 创建快捷键映射
  -- 这会将 <leader>hw 映射到 say_hello 函数
  if opts.create_keymap then
    vim.keymap.set('n', '<leader>hw', M.say_hello, { 
      desc = "Say Hello World",
      noremap = true,
      silent = true 
    })
  end
  
  print("Hello World 插件已加载! 试试 :HelloWorld 命令")
end

-- 返回模块表
-- 这样其他地方就可以使用 require('hello-world') 来加载这个模块
return M
